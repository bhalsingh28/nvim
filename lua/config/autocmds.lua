-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")


-- Helper: Reuse terminal split
local function run_in_terminal(cmd)
  -- Reuse terminal buffer if it exists
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buftype == "terminal" then
      vim.api.nvim_set_current_buf(buf)
      vim.cmd("stopinsert")
      vim.api.nvim_feedkeys("i" .. cmd .. "\n", "n", false)
      return
    end
  end

  -- No terminal found, open one
  vim.cmd("botright split | terminal")
  vim.api.nvim_feedkeys("i" .. cmd .. "\n", "n", false)
end

-- CPP runner
vim.api.nvim_create_autocmd("FileType", {
  pattern = "cpp",
  callback = function()
    vim.keymap.set("n", "<leader>r", function()
      local input = vim.fn.expand("%:p")
      local output = vim.fn.expand("%:p:r")
      vim.cmd("w") -- Save file
      run_in_terminal("g++ '" .. input .. "' -o '" .. output .. "' && '" .. output .. "'")
    end, { buffer = true, desc = "Run C++ file" })
  end,
})

-- Python runner
vim.api.nvim_create_autocmd("FileType", {
  pattern = "python",
  callback = function()
    vim.keymap.set("n", "<leader>r", function()
      local file = vim.fn.expand("%")
      vim.cmd("w") -- Save file
      run_in_terminal("python3 " .. file)
    end, { buffer = true, desc = "Run Python file" })
  end,
})

vim.api.nvim_create_autocmd("InsertEnter", {
  callback = function()
    vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50"
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    vim.opt.guicursor = "n-v-c:block"
  end,
})
