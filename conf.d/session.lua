local state_dir = vim.fn.stdpath("state")
local session_file = state_dir .. "/session.vim"

vim.fn.mkdir(state_dir, "p")

vim.opt.sessionoptions = {
  "buffers",
  "curdir",
  "folds",
  "tabpages",
  "winsize",
}

-- Automatically save session on exit
vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    if vim.fn.argc() == 0 and vim.fn.bufname("%") == "" then
      return
    end

    vim.cmd("mksession! " .. vim.fn.fnameescape(session_file))
  end,
})

-- Restore last session
vim.keymap.set("n", "s", function()
  if vim.fn.filereadable(session_file) == 1 then
    vim.cmd("source " .. vim.fn.fnameescape(session_file))
  else
    vim.notify("No saved session found")
  end
end, { desc = "Restore Last Session" })
