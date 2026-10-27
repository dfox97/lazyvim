-- Slim Neovim 0.12 config: vim.pack + native LSP (no lazy.nvim, no LazyVim, no Mason).
-- Prereqs: git, and LSP servers on PATH (see README.md).

-- Run conf.d/*.lua in alphabetical order (glob this config dir directly;
-- nvim_get_runtime_file(pattern, false) returns only the FIRST match, not one per dir).
local conf_dir = vim.fn.stdpath("config") .. "/conf.d"
for _, script in ipairs(vim.fn.glob(conf_dir .. "/*.lua", false, true)) do
  dofile(script)
end
