#!/usr/bin/env python3
"""Extract Hangul layout data from Online-HanGeul-IME JS source.

Uses Node.js to evaluate the JS files and resolve all combination tables
(handling .slice(), .concat(), .unshift() etc.), then uses regex to extract
the layout registry metadata (variable name mappings).

Usage:
    python3 extract_layouts.py > hangul-input-data.el
"""

import json
import os
import re
import subprocess
import sys


def run_node_dump():
    """Run dump_tables.js to get resolved table data."""
    script = os.path.join(os.path.dirname(__file__), "scripts", "dump_tables.js")
    result = subprocess.run(
        ["node", script], capture_output=True, text=True, timeout=30
    )
    if result.returncode != 0:
        print(f"Error running dump_tables.js:\n{result.stderr}", file=sys.stderr)
        sys.exit(1)
    return json.loads(result.stdout)


def extract_metadata(file_path):
    """Extract layout registry metadata using regex (variable name mappings)."""
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Remove block comments to avoid matching commented-out fields
    content = re.sub(r"/\*.*?\*/", "", content, flags=re.DOTALL)

    entries = []
    for match in re.finditer(r"\.push\(\{(.*?)\}\)", content, re.DOTALL):
        inner = match.group(1)
        entry = {}

        type_name_m = re.search(r"type_name:\s*'([^']+)'", inner)
        if type_name_m:
            entry["type_name"] = type_name_m.group(1)

        full_name_m = re.search(r"full_name:\s*'([^']+)'", inner)
        if full_name_m:
            entry["full_name"] = full_name_m.group(1)

        ke_m = re.search(r"KE:\s*'([^']+)'", inner)
        if ke_m:
            entry["KE"] = ke_m.group(1)

        layout_m = re.search(r"\blayout:\s*(\w+)", inner)
        if layout_m:
            entry["layout"] = layout_m.group(1)

        # moachigi combination table (takes priority)
        moa_combo_m = re.search(
            r"moachigi_hangeul_combination_table:\s*(\w+)", inner
        )
        if moa_combo_m:
            entry["moa_combo"] = moa_combo_m.group(1)
            entry["type"] = "moachigi"
        else:
            combo_m = re.search(r"\bhangeul_combination_table:\s*(\w+)", inner)
            if combo_m:
                entry["combo"] = combo_m.group(1)

            # Infer type from name
            tn = entry.get("type_name", "")
            if tn.startswith("2-") or tn.startswith("2_"):
                entry["type"] = "2set"
            else:
                entry["type"] = "3set"

        if entry.get("KE") == "Ko" and "type_name" in entry:
            entries.append(entry)
    return entries


def format_layout_codes(values):
    """Format layout array values as Elisp hex codes."""
    parts = []
    for v in values:
        parts.append(f"#x{v:04X}" if v > 0xFF else f"#x{v:02X}")
    return " ".join(parts)


def format_combo_table(entries):
    """Format combination table entries as Elisp alist."""
    lines = []
    for entry in entries:
        if isinstance(entry, dict):
            # Object style {phonemes: [...], char: ...} (moachigi)
            phonemes = entry.get("phonemes", [])
            char_val = entry.get("char")
            if phonemes and char_val is not None:
                p_list = sorted(phonemes)
                p_str = " ".join(f"#x{p:04X}" for p in p_list)
                lines.append(f"    (({p_str}) . #x{char_val:04X})")
        elif isinstance(entry, list) and len(entry) == 2:
            # Array style [combined_key, result]
            first_raw = entry[0]
            second = entry[1]
            if first_raw > 0xFFFF:
                a = first_raw >> 16
                b = first_raw & 0xFFFF
                lines.append(f"    ((#x{a:04X} #x{b:04X}) . #x{second:04X})")
            else:
                lines.append(f"    ((#x{first_raw:04X}) . #x{second:04X})")
    return "\n".join(lines)


def main():
    # Get resolved table data from Node.js
    data = run_node_dump()
    layouts = data["layouts"]
    combo_tables = data["combination_tables"]

    # Get registry metadata from Python regex
    base_dir = "Online-HanGeul-IME"
    all_metadata = []
    for f in ["keyboard_layouts.js", "additional_layouts.js"]:
        path = os.path.join(base_dir, f)
        if os.path.exists(path):
            all_metadata.extend(extract_metadata(path))

    # Track which combo table names are actually used by layouts
    used_combo_tables = set()
    for meta in all_metadata:
        for key in ("combo", "moa_combo"):
            if key in meta:
                used_combo_tables.add(meta[key])
    # Always include the default
    used_combo_tables.add("hangeul_combination_table_default")

    # Track which layout names are used
    used_layouts = set(meta["layout"] for meta in all_metadata if "layout" in meta)

    # Generate Elisp
    print(
        ";;; hangul-input-data.el --- Data tables for Hangul Input -*- lexical-binding: t; -*-\n"
    )
    print(";; Copyright (C) 2026  OpenCode\n")
    print(";;; Commentary:")
    print(";; Auto-generated from Online-HanGeul-IME source.\n")
    print(";;; Code:\n")

    # Helper function
    print("(defun hangul-input--make-keymap (start-char codes)")
    print('  "Create a keymap alist from CODES starting at START-CHAR."')
    print("  (let ((map nil) (i 0))")
    print("    (dolist (code codes)")
    print("      (push (cons (+ start-char i) code) map)")
    print("      (setq i (1+ i)))")
    print("    (nreverse map)))\n")

    # Print Layout Keymaps (only those used in registry)
    for name in sorted(layouts.keys()):
        if name not in used_layouts:
            continue
        values = layouts[name]
        elisp_name = name.replace("_", "-")
        codes_str = format_layout_codes(values)
        print(f"(defconst hangul-input-{elisp_name}-codes")
        print(f"  '({codes_str}))")
        print(f"(defconst hangul-input-{elisp_name}")
        print(f"  (hangul-input--make-keymap #x21 hangul-input-{elisp_name}-codes))\n")

    # Print Combination Tables (only those used by layouts)
    for name in sorted(combo_tables.keys()):
        if name not in used_combo_tables:
            continue
        entries = combo_tables[name]
        elisp_name = name.replace("_", "-")
        converted = format_combo_table(entries)
        print(f"(defconst hangul-input-{elisp_name}")
        if converted:
            print(f"  '(\n{converted}\n  ))\n")
        else:
            print(f"  '(\n  ))\n")

    # Print Registry
    print("(defconst hangul-input-layouts")
    print("  '(")
    for meta in all_metadata:
        if "layout" not in meta:
            continue
        layout_var = f"hangul-input-{meta['layout'].replace('_', '-')}"
        type_str = meta.get("type", "3set")

        if "moa_combo" in meta:
            combo_var = f"hangul-input-{meta['moa_combo'].replace('_', '-')}"
        elif "combo" in meta:
            combo_var = f"hangul-input-{meta['combo'].replace('_', '-')}"
        else:
            combo_var = "hangul-input-hangeul-combination-table-default"

        desc_part = ""
        if "full_name" in meta:
            desc_part = f' :description "{meta["full_name"]}"'

        print(
            f'    ("{meta["type_name"]}" . (:keymap {layout_var} :type {type_str} :combination-table {combo_var}{desc_part}))'
        )
    print("  ))")

    print("\n(provide 'hangul-input-data)")


if __name__ == "__main__":
    main()
