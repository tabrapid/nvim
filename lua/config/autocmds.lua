-- Small quality-of-life autocmds.
local group = vim.api.nvim_create_augroup("TabrapidConfig", { clear = true })

vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = group,
  pattern = "*",
  callback = function()
    -- Remove trailing whitespace on save, except for diff-sensitive filetypes.
    if vim.bo.filetype ~= "diff" then
      local view = vim.fn.winsaveview()
      vim.cmd([[%s/\s\+$//e]])
      vim.fn.winrestview(view)
    end
  end,
})
