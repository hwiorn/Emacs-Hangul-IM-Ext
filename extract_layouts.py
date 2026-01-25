import re
import os


def parse_js_array(content, start_index):
    """Parse a JS array starting at start_index, handling nested arrays."""
    stack = []
    i = start_index
    if content[i] != "[":
        return None, i

    stack.append("[")
    i += 1
    start = i

    while i < len(content) and stack:
        char = content[i]
        if char == "[":
            stack.append("[")
        elif char == "]":
            stack.pop()
            if not stack:
                return content[start:i], i + 1
        i += 1
    return None, i


def clean_array_content(text):
    """Convert JS hex/comments to Elisp hex list."""
    # Remove comments
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.DOTALL)
    text = re.sub(r"//.*", "", text)
    # Convert 0x to #x
    text = text.replace("0x", "#x")
    # Replace [ ] with ( )
    text = text.replace("[", "(").replace("]", ")")
    # Replace , with space
    text = text.replace(",", " ")
    # Collapse spaces
    text = re.sub(r"\s+", " ", text).strip()
    return text


def extract_layouts(file_path):
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    layouts = {}

    # Find layout definitions: Name_layout = [...]
    # Regex for assignment
    layout_assign_re = re.compile(r"(\w+_layout)\s*=\s*\[")

    for match in layout_assign_re.finditer(content):
        name = match.group(1)
        array_content, end_idx = parse_js_array(content, match.end() - 1)
        if array_content:
            layouts[name] = clean_array_content(array_content)

    # Find combination tables: Name_combination_table = [...]
    combo_assign_re = re.compile(r"(\w+_combination_table)\s*=\s*\[")
    for match in combo_assign_re.finditer(content):
        name = match.group(1)
        array_content, end_idx = parse_js_array(content, match.end() - 1)
        if array_content:
            # Combination tables need special handling for {phonemes:..., char:...}
            # But wait, the JS uses objects. Elisp needs alists.
            # I'll just store the raw cleaned content and fix it manually or improve cleaner?
            # The cleaner replaces [ ] with ( ). JS objects { } will remain.
            # I need to convert {phonemes: [...], char: ...} to ((...) . ...)

            # Let's refine the cleaner for combo tables later or just dump it.
            # For now, just dump.
            layouts[name] = array_content  # Keep raw for now to post-process

    return layouts


def extract_metadata(file_path):
    with open(file_path, "r", encoding="utf-8") as f:
        content = f.read()

    # Find .push({...})
    # This is hard with regex because of nesting.
    # But usually it's one line or simple block.
    entries = []
    for match in re.finditer(r"\.push\(\{(.*?)\}\)", content, re.DOTALL):
        inner = match.group(1)
        entry = {}
        # Parse key: value
        # type_name: '...'
        type_name_m = re.search(r"type_name:\s*'([^']+)'", inner)
        if type_name_m:
            entry["type_name"] = type_name_m.group(1)

        full_name_m = re.search(r"full_name:\s*'([^']+)'", inner)
        if full_name_m:
            entry["full_name"] = full_name_m.group(1)

        layout_m = re.search(r"layout:\s*(\w+)", inner)
        if layout_m:
            entry["layout"] = layout_m.group(1)

        combo_m = re.search(r"hangeul_combination_table:\s*(\w+)", inner)
        if combo_m:
            entry["combo"] = combo_m.group(1)

        moa_combo_m = re.search(r"moachigi_hangeul_combination_table:\s*(\w+)", inner)
        if moa_combo_m:
            entry["moa_combo"] = moa_combo_m.group(1)
            entry["type"] = "moachigi"
        else:
            # Infer type
            if "2-" in entry.get("type_name", ""):
                entry["type"] = "2set"
            elif "3-" in entry.get("type_name", "") or "Sin3" in entry.get(
                "type_name", ""
            ):
                entry["type"] = "3set"
            else:
                entry["type"] = "3set"  # Default fallback

        if "type_name" in entry:
            entries.append(entry)
    return entries


def convert_combo_table(js_content):
    # Convert JS object style to Elisp alist
    # {phonemes: [0x1169,0x1161,0x1175], char: 0x116B}
    # -> ((#x1169 #x1161 #x1175) . #x116B)

    # Also [0x11001100,0x1101] -> ((#x1100 #x1100) . #x1101) (Sequential)

    lines = []
    # Remove comments
    js_content = re.sub(r"/\*.*?\*/", "", js_content, flags=re.DOTALL)

    # Check if it's object style or array style
    if "phonemes:" in js_content:
        # Object style (Moachigi)
        # {phonemes: [a,b,c], char: d}
        matches = re.finditer(r"phonemes:\s*\[(.*?)\],\s*char:\s*(\w+)", js_content)
        for m in matches:
            phonemes = m.group(1).replace("0x", "#x").replace(",", " ")
            char = m.group(2).replace("0x", "#x")
            # Sort phonemes for canonical lookup (Moachigi)
            p_list = [x.strip() for x in phonemes.split()]
            p_list.sort()
            phonemes_sorted = " ".join(p_list)
            lines.append(f"    (({phonemes_sorted}) . {char})")
    else:
        # Array style (Sequential)
        # [0x11001100,0x1101]
        # Need to split the first number into two 16-bit numbers?
        # 0x11001100 -> 1100, 1100
        matches = re.finditer(r"\[(0x[0-9a-fA-F]+),\s*(0x[0-9a-fA-F]+)\]", js_content)
        for m in matches:
            first_raw = int(m.group(1), 16)
            second = m.group(2).replace("0x", "#x")

            # Split first_raw if > 0xFFFF
            if first_raw > 0xFFFF:
                a = first_raw >> 16
                b = first_raw & 0xFFFF
                lines.append(f"    ((#x{a:04X} #x{b:04X}) . {second})")
            else:
                # Maybe it's single char? But sequential usually pairs.
                # If it's single, format as ((#x...) . #x...)
                lines.append(f"    ((#x{first_raw:04X}) . {second})")

    return "\n".join(lines)


def main():
    base_dir = "Online-HanGeul-IME"
    files = ["keyboard_layouts.js", "additional_layouts.js"]

    all_layouts = {}
    all_metadata = []

    for f in files:
        path = os.path.join(base_dir, f)
        if os.path.exists(path):
            all_layouts.update(extract_layouts(path))
            all_metadata.extend(extract_metadata(path))

    # Special case for QWERTY (generated in JS)
    qwerty_codes = " ".join([f"#x{i:02X}" for i in range(0x21, 0x7F)])
    all_layouts["En_QWERTY_layout"] = qwerty_codes

    # Special case for default combination table
    default_combo = """[
		[0x11001100,0x1101],
		[0x11031103,0x1104],
		[0x11071107,0x1108],
		[0x11091109,0x110A],
		[0x110C110C,0x110D],
		[0x11691161,0x116A],
		[0x11691162,0x116B],
		[0x11691175,0x116C],
		[0x116E1165,0x116F],
		[0x116E1166,0x1170],
		[0x116E1175,0x1171],
		[0x11731175,0x1174],
		[0x119E1175,0x11A1],
		[0x119E119E,0x11A2],
		[0x11A811A8,0x11A9],
		[0x11A811BA,0x11AA],
		[0x11AB11BD,0x11AC],
		[0x11AB11C2,0x11AD],
		[0x11AF11A8,0x11B0],
		[0x11AF11B7,0x11B1],
		[0x11AF11B8,0x11B2],
		[0x11AF11BA,0x11B3],
		[0x11AF11C0,0x11B4],
		[0x11AF11C1,0x11B5],
		[0x11AF11C2,0x11B6],
		[0x11B811BA,0x11B9],
		[0x11BA11BA,0x11BB]
    ]"""
    all_layouts["hangeul_combination_table_default"] = clean_array_content(
        default_combo
    )

    # Generate Elisp
    print(
        ";;; hangul-input-data.el --- Data tables for Hangul Input -*- lexical-binding: t; -*-\n"
    )
    print(";; Copyright (C) 2026  OpenCode\n")
    print(";;; Commentary:")
    print(";; Auto-generated from Online-HanGeul-IME source.\n")
    print(";;; Code:\n")

    print("(defun hangul-input--make-keymap (start-char codes)")
    print('  "Create a keymap alist from CODES starting at START-CHAR."')
    print("  (let ((map nil) (i 0))")
    print("    (dolist (code codes)")
    print("      (push (cons (+ start-char i) code) map)")
    print("      (setq i (1+ i)))")
    print("    (nreverse map)))\n")

    # Print Layout Codes
    for name, content in all_layouts.items():
        if "combination_table" in name:
            # Print combination table
            converted = convert_combo_table(content)
            print(f"(defconst hangul-input-{name.replace('_', '-')}")
            print(f"  '(\n{converted}\n  ))")
        else:
            # Print keymap codes
            # content is already cleaned string of codes
            print(f"(defconst hangul-input-{name.replace('_', '-')}-codes")
            print(f"  '({content}))")
            print(f"(defconst hangul-input-{name.replace('_', '-')}")
            print(
                f"  (hangul-input--make-keymap #x21 hangul-input-{name.replace('_', '-')}-codes))\n"
            )

    # Print Registry
    print("(defconst hangul-input-layouts")
    print("  '(")
    for meta in all_metadata:
        if "layout" not in meta:
            continue

        # Check if layout exists
        if meta["layout"] not in all_layouts and meta["layout"] != "En_QWERTY_layout":
            continue

        layout_var = f"hangul-input-{meta['layout'].replace('_', '-')}"
        type_str = meta.get("type", "3set")

        combo_part = ""
        if "moa_combo" in meta:
            combo_var = f"hangul-input-{meta['moa_combo'].replace('_', '-')}"
            combo_part = f" :combination-table {combo_var}"
        elif "combo" in meta:
            combo_var = f"hangul-input-{meta['combo'].replace('_', '-')}"
            combo_part = f" :combination-table {combo_var}"
        else:
            # Default combo table
            combo_part = (
                " :combination-table hangul-input-hangeul-combination-table-default"
            )

        desc_part = ""
        if "full_name" in meta:
            desc_part = f' :description "{meta["full_name"]}"'

        print(
            f'    ("{meta["type_name"]}" . (:keymap {layout_var} :type {type_str}{combo_part}{desc_part}))'
        )
    print("  ))")

    print("\n(provide 'hangul-input-data)")


if __name__ == "__main__":
    main()
