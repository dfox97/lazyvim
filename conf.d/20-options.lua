-- 20-options.lua — ported from old config (options.lua + keymaps.lua), minus LazyVim-specifics.
local opt = vim.opt

opt.number = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true
opt.smartindent = true
opt.autoindent = true
opt.wrap = false
opt.hlsearch = true
opt.showmatch = true
opt.termguicolors = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.clipboard = "unnamedplus"
opt.numberwidth = 3
opt.showcmd = true
opt.cmdheight = 0
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.diffopt:append("vertical")
opt.updatetime = 50
opt.laststatus = 3
opt.cursorline = true
-- Block in normal mode, thin vertical bar in insert mode, underline in replace mode.
opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20"
vim.g.mapleader = " "

-- Native 0.12 completion UI (blink.cmp overrides when loaded)
opt.completeopt = { "menu", "menuone", "noinsert", "popup" }
opt.autocomplete = true

-- Rounded borders everywhere, incl. float diagnostics/hover (0.12 native)
vim.o.winborder = "rounded"

-- njk → html filetype
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  pattern = "*.njk",
  command = "set filetype=html",
})
-- keymaps (ported)
local map = vim.keymap.set
map("n", "<C-z>", "<NOP>", { noremap = true, silent = true })
map("v", "<C-z>", "<NOP>", { noremap = true, silent = true })
map("n", "<leader>us", function()
  vim.wo.spell = not vim.wo.spell
  vim.notify("Spell checking " .. (vim.wo.spell and "enabled" or "disabled"))
end, { desc = "Toggle Spelling" })
map("n", "<leader>w", ":vsp<CR>", { silent = true })
map("n", "<c-k>", ":wincmd k<CR>")
map("n", "<c-j>", ":wincmd j<CR>")
map("n", "<c-h>", ":wincmd h<CR>")
map("n", "<c-l>", ":wincmd l<CR>")
map("n", "<A-j>", ":m .+1<CR>==", { silent = true })
map("n", "<A-k>", ":m .-2<CR>==", { silent = true })
map("n", "<A-Up>", ":m .-2<CR>==", { silent = true })
map("n", "<A-Down>", ":m .+1<CR>==", { silent = true })
map("n", "zo", "za", { silent = true })
map("i", "<C-c>", "<Esc>", { noremap = true })

-- Neo-tree explorer
map("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle File Explorer" })

-- fzf-lua pickers
map("n", "<leader><leader>", "<cmd>FzfLua files<cr>", { desc = "Find Files" })
map("n", "<leader>ff", "<cmd>FzfLua live_grep<cr>", { desc = "Grep" })
map("n", "<leader>sG", "<cmd>FzfLua live_grep<cr>", { desc = "Search Project Text" })
map("n", "<leader>sw", "<cmd>FzfLua grep_cword<cr>", { desc = "Search Word Under Cursor" })
map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
map("n", "<leader>fD", "<cmd>FzfLua files cwd=%:p:h<cr>", { desc = "Find Files in Current Dir" })

-- fold with ufo
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldenable = true
map("n", "zR", require("ufo").openAllFolds)
map("n", "zM", require("ufo").closeAllFolds)
