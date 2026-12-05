-- Keep the plugin set intentionally small.
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash", "c", "cpp", "diff", "git_config", "gitcommit",
        "git_rebase", "gitignore", "json", "lua", "luadoc",
        "markdown", "markdown_inline", "python", "query",
        "toml", "vim", "vimdoc", "yaml",
      },
    },
  },
}
