-- Catppuccin: attractive, readable theme with broad terminal support.
return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = false,
      integrations = {
        treesitter = true,
        telescope = true,
        native_lsp = { enabled = true },
        which_key = true,
        gitsigns = true,
        snacks = true,
        noice = true,
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
