-- cruor lualine theme
-- mode pill (section a) is the only color block. b and c blend into editor bg.
-- mode hue indicates state:
--   normal=warning red (the spotlight, while you read), insert=olive (lab glass),
--   visual=rust-bleed (selection emphasis), replace=oxblood (base red, danger),
--   command=steel (surveillance/CCTV channel), terminal=bruise.

local p = {
  bg          = "#0a0a0a",
  bg_panel    = "#181818",
  bg_dim      = "#121212",
  fg          = "#d4ccc0",
  fg_subtle   = "#a8a098",
  fg_dim      = "#6a6664",
  accent      = "#cc1f2a", -- warning red
  oxblood     = "#7a1820",
  rust        = "#a83820",
  steel       = "#7a90a0",
  olive       = "#7c7858",
  bruise      = "#8a4a5a",
}

return {
  normal = {
    a = { fg = p.bg, bg = p.accent, gui = "bold" },
    b = { fg = p.rust, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  insert = {
    a = { fg = p.bg, bg = p.olive, gui = "bold" },
    b = { fg = p.rust, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  visual = {
    a = { fg = p.bg, bg = p.rust, gui = "bold" },
    b = { fg = p.rust, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  replace = {
    a = { fg = p.fg, bg = p.oxblood, gui = "bold" },
    b = { fg = p.rust, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  command = {
    a = { fg = p.bg, bg = p.steel, gui = "bold" },
    b = { fg = p.rust, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  terminal = {
    a = { fg = p.bg, bg = p.bruise, gui = "bold" },
    b = { fg = p.rust, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  inactive = {
    a = { fg = p.fg_dim, bg = p.bg_panel },
    b = { fg = p.fg_dim, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
}
