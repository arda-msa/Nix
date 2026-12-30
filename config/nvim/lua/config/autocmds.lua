-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

local linenumbers = vim.api.nvim_create_augroup("LineNumbers", { clear = true })

-- Absolute numbers in insert mode, relative in normal mode
vim.api.nvim_create_autocmd("InsertEnter", {
  group = linenumbers,
  callback = function()
    if vim.wo.number then
      vim.opt_local.relativenumber = false
    end
  end,
  desc = "Absolute line numbers in insert mode",
})

vim.api.nvim_create_autocmd("InsertLeave", {
  group = linenumbers,
  callback = function()
    if vim.wo.number then
      vim.opt_local.relativenumber = true
    end
  end,
  desc = "Relative line numbers in normal mode",
})
