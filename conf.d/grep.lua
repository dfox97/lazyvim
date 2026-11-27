local map = vim.keymap.set

-- Search word under cursor
map("n", "<leader>sw", "<cmd>FzfLua grep_cword<cr>", {
  desc = "Search Word Under Cursor",
})

-- Search highlighted text
map("x", "<leader>sw", "<cmd>FzfLua grep_visual<cr>", {
  desc = "Search Selected Text",
})
