-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Format file with <leader>f (using LazyVim's built-in LSP formatting)

vim.keymap.set("n", "<leader>f", function()
  vim.lsp.buf.format()
end, { desc = "Format file", silent = true })

local api = require("Comment.api")

-- Normal + Visual mode: Space + / to toggle comment
vim.keymap.set({ "n", "v" }, "<leader>/", function()
  api.toggle.linewise.current()
end, { noremap = true, silent = true, desc = "Toggle comment" })

-- Insert mode: Space + / to comment and stay in insert mode
vim.keymap.set("i", "<leader>/", function()
  vim.api.nvim_input("<Esc>")
  api.toggle.linewise.current()
  vim.api.nvim_input("a")
end, { noremap = true, silent = true, desc = "Toggle comment in insert" })

vim.keymap.set("n", "<leader>rr", function()
  vim.cmd("w") -- Save the file first
  local file = vim.fn.expand("%:p") -- Full path to current file
  local script = vim.fn.expand("~/.local/bin/run-in-konsole.sh") -- Expand ~ properly
  vim.fn.jobstart({ script, file }, { detach = true })
end, { desc = "Run file in new Konsole window" })

vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode with jk" })

vim.keymap.set("n", "<A-h>", ":bprev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<A-l>", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<A-c>", ":bd<CR>", {desc = "Close Buffer"})
