-- archival lualine theme
-- mode pill (section a) is the only color block. b and c blend into editor bg.
-- mode hue indicates state: orange=normal, green=insert, brass=visual, coral=replace, teal=command.

local p = {
  bg          = "#0e0f0a",
  bg_panel    = "#1c1e12",
  bg_dim      = "#181a10",
  fg          = "#b09767",
  fg_subtle   = "#998a5e",
  fg_dim      = "#6a5832",
  accent      = "#ffb347",
  brass       = "#b89460",
  coral       = "#b25839",
  teal        = "#5fa080",
  green       = "#8a9550",
}

return {
  normal = {
    a = { fg = p.bg, bg = p.accent, gui = "bold" },
    b = { fg = p.brass, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  insert = {
    a = { fg = p.bg, bg = p.green, gui = "bold" },
    b = { fg = p.brass, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  visual = {
    a = { fg = p.bg, bg = p.brass, gui = "bold" },
    b = { fg = p.brass, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  replace = {
    a = { fg = p.bg, bg = p.coral, gui = "bold" },
    b = { fg = p.brass, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  command = {
    a = { fg = p.bg, bg = p.teal, gui = "bold" },
    b = { fg = p.brass, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  terminal = {
    a = { fg = p.bg, bg = p.teal, gui = "bold" },
    b = { fg = p.brass, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
  inactive = {
    a = { fg = p.fg_dim, bg = p.bg_panel },
    b = { fg = p.fg_dim, bg = p.bg_panel },
    c = { fg = p.fg_dim, bg = p.bg },
  },
}
