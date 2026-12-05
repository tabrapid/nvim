-- Language servers and tools managed by Mason.
-- clangd is required for C/C++; GCC/G++ remain the compiler toolchain.
return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "clangd",
        "basedpyright",
        "ruff",
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {},
        basedpyright = {},
        ruff = {},
      },
    },
  },
}
