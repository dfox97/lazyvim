-- Grep the visual selection with ripgrep, results in quickfix.
vim.opt.grepprg = "rg --vimgrep"
vim.opt.grepformat = "%f:%l:%c:%m"

vim.keymap.set("v", "<leader>sw", function()
  local start = vim.fn.getpos("v")[2]
  local finish = vim.fn.getpos(".")[2]
  local lines = vim.api.nvim_buf_get_lines(0, start - 1, finish, false)
  local word = table.concat(lines, " "):gsub("%s+", " ")
  if word ~= "" then
    vim.cmd("grep " .. vim.shellescape(word))
    vim.cmd("copen")
  end
end)
