-- Session restore: 's' reloads the last session (windows, splits, buffers).
local state_dir = vim.fn.stdpath("state") .. "/nvim"
local session_file = state_dir .. "/session.vim"

vim.fn.mkdir(state_dir, "p")

vim.api.nvim_create_autocmd("VimLeavePre", {
  command = "silent! mksession " .. vim.fn.fnameescape(session_file),
})

vim.keymap.set("n", "s", function()
  if vim.uv.fs_stat(session_file) then
    vim.cmd("silent! source " .. vim.fn.fnameescape(session_file))
  end
end)
