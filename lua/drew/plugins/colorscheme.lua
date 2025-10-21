-- lua/drew/plugins/catppuccin.lua (or wherever you configure it)
return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000, -- load before other UI plugins
  config = function()
    require("catppuccin").setup({
      flavour = "macchiato", -- latte | frappe | macchiato | mocha
      integrations = {
        -- turn on the plugins you actually use
        lsp_trouble = true,
        lsp_saga = false,
        native_lsp = { enabled = true },
        treesitter = true,
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        telescope = true,
        which_key = true,
        mason = true,
        alpha = true,
        -- add others you use: noice = true, notify = true, dashboard/alpha, etc.
        lualine = true, -- key: lets Catppuccin theme your statusline
      },
    })
    vim.cmd.colorscheme("catppuccin") -- or :colorscheme catppuccin-macchiato
  end,
}
