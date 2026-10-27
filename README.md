# slim Neovim 0.12 config (`slim-0.12` branch)

Built on Neovim 0.12 built-ins: `vim.pack` (package manager), `vim.lsp.config`/`vim.lsp.enable` (LSP), `vim.treesitter.start` (highlighting), native completion (`vim.opt.autocomplete`).

~10 plugins, no lazy.nvim, no LazyVim, no Mason. All config is `conf.d/*.lua`, executed alphabetically.

## Prerequisites

| Tool | Needed for | Install |
|---|---|---|
| git | vim.pack | [git-scm.com](https://git-scm.com) |
| Neovim 0.12+ | everything | [neovim.io](https://neovim.io) |
| node + npm | TS/JS/HTML/CSS/ESLint/Angular/nx servers | `npm i -g @vtsls/language-server typescript vscode-langservers-extracted @angular/language-server nxls` |
| dotnet SDK 8+ | C# (roslyn) | `dotnet tool install -g roslyn-language-server` |
| marksman | markdown | `scoop install marksman` or [releases](https://github.com/artempyanykh/marksman/releases) |
| fzf | pickers (optional) | `winget install junegunn.fzf` |
| lua-language-server | lua (optional) | [releases](https://github.com/LuaLS/lua-language-server/releases) |
| stylua, prettierd, shfmt | formatting (optional) | `scoop install stylua` / `npm i -g @fsouza/prettierd` |

## Usage

Neovim uses this config by default when the repo is cloned to `~\AppData\Local\nvim` (checkout this branch). Your old setup stays on the `windows` branch.

First start: `vim.pack.add` clones plugins automatically. Then `:TSInstall typescript css html vue c_sharp astro` for parsers (needs `tree-sitter-cli >= 0.22` + MSVC Build Tools; `npm i -g tree-sitter-cli`). Because `TSInstall` compiles asynchronously, run nvim from a "x64 Native Tools Command Prompt" (or via `%LOCALAPPDATA%\nvim-data\nvim-msvc.bat`) and wait for the "Language installed" messages. Bundled with 0.12 already: c, lua, markdown, vim, vimdoc, query.

## Layout

- `init.lua` — loads `conf.d/*.lua` in order
- `10-plugins.lua` — `vim.pack.add` declarations
- `20-options.lua` — options + keymaps (ported)
- `30-lsp.lua` — `vim.lsp.config` + `vim.lsp.enable`
- `40-plugin-config.lua` — per-plugin setup

## Update plugins

`:PackUpdate` — review, then `:write` to confirm. Lockfile `nvim-pack-lock.json` should be committed.

## LSP server binaries

Existing Mason downloads under `stdpath("data")/mason/packages` are used directly. Standalone exes (e.g. marksman) go in `stdpath("data")/bin`.
