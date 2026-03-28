#!/usr/bin/env node
// Evaluate Online-HanGeul-IME JS files and dump all layout/combination data as JSON.
// Used by extract_layouts.py to generate hangul-input-data.el.

const fs = require('fs');
const vm = require('vm');
const path = require('path');

const baseDir = path.join(__dirname, '..', 'Online-HanGeul-IME');

// Create a sandbox context with stubs for browser globals
const ctx = {
  keyboard_layout_info: function() {},
  additional_layouts: [],
  keyboard_layouts: [],
  console: console,
};
ctx.keyboard_layouts[0] = {};
ctx.additional_layouts[0] = {};
vm.createContext(ctx);

// Load and execute JS files in order
for (const f of ['keyboard_layouts.js', 'additional_layouts.js']) {
  const code = fs.readFileSync(path.join(baseDir, f), 'utf8');
  vm.runInContext(code, ctx, { filename: f });
}

// Call init functions
vm.runInContext(`
  input_keyboard_layout_info();
  input_combination_table_info();
  input_additional_keyboard_layout_info();
  input_additional_combination_table_info();
`, ctx);

// Collect all arrays from context
const result = { layouts: {}, combination_tables: {} };
const skip = new Set(['keyboard_layouts', 'additional_layouts']);

for (const key of Object.keys(ctx)) {
  if (skip.has(key)) continue;
  const val = ctx[key];
  if (!Array.isArray(val) || val.length === 0) continue;

  if (key.includes('combination_table')) {
    result.combination_tables[key] = val;
  } else if (!key.includes('sublayout') && !key.includes('capslock')
      && !key.includes('abbreviation') && !key.includes('_sign')
      && !key.includes('extended_sign') && !key.includes('_Semoe_extended')
      && !key.includes('_Sin3_extended')) {
    // Flatten [code, flag] pairs to just code
    result.layouts[key] = val.map(v => Array.isArray(v) ? v[0] : v);
  }
}

process.stdout.write(JSON.stringify(result, null, 2));
