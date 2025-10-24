-- lua/drew/plugins/catppuccin.lua (or wherever you configure it)
return {
  --  NOTE : Catppuccin
  {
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
      --    vim.cmd.colorscheme("catppuccin") -- or :colorscheme catppuccin-macchiato
    end,
  },
  --  NOTE : tokyonight
  {
    "folke/tokyonight.nvim",
    name = "folkeTokyonight",
    priority = 1000,
    config = function()
      -- local transparent = true
      -- local bg_highlight = "#143652"

      require("tokyonight").setup({
        style = "night", -- choose either night, storm, day, or moon
        -- transparent = transparent,

        integrations = {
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
          lualine = true,
        },
      })

      -- styles = {
      -- comments = { italic = false },
      -- keywords = { italic = false },
      -- sidebars = transparent and "transparent" or "dark",
      -- floats = transparent and "transparent" or "dark",
      -- },
      -- on_colors = function(colors)
      -- colors.bg_highlight = bg_highlight
    end,
  },
}
