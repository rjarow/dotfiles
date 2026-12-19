-- point lualine at our archival theme (defined in lua/lualine/themes/archival.lua)
return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = "archival"
      return opts
    end,
  },
}
