# slim Neovim 0.12 config (`slim-0.12` branch)

Built on Neovim 0.12 built-ins: `vim.pack` (package manager), `vim.lsp.config`/`vim.lsp.enable` (LSP), `vim.treesitter.start` (highlighting), native completion (`vim.opt.autocomplete`).

15 plugins, no lazy.nvim, no LazyVim, no Mason. All config is `conf.d/*.lua`, executed alphabetically.

## Dependencies and installation (Windows)

### Core tools

| Tool | Needed for | Install |
|---|---|---|
| **Neovim 0.12+** | Native `vim.pack` and the APIs used by this config | [Neovim releases](https://github.com/neovim/neovim/releases); use a nightly build if stable is still below 0.12 |
| **Git** | Downloading/updating plugins and Git status | `winget install --id Git.Git -e` |
| **fzf** | fzf-lua file, buffer, and search pickers | `winget install --id junegunn.fzf -e` |
| **ripgrep** (`rg`) | Project-wide text search (`Space f f`); also useful for file discovery | `winget install --id BurntSushi.ripgrep.MSVC -e` |
| **Nerd Font** | File/folder icons in Neo-tree and fzf-lua | Install a font from [nerdfonts.com](https://www.nerdfonts.com/font-downloads), then select it in your terminal settings |

Run these in PowerShell, then restart your terminal so PATH changes take effect:

```powershell
winget install --id Git.Git -e
winget install --id junegunn.fzf -e
winget install --id BurntSushi.ripgrep.MSVC -e
```

Install Neovim separately and confirm `nvim --version` reports **0.12 or newer**. Do not assume the version supplied by your package manager meets this requirement.

### Optional command-line tools

| Tool | Purpose | Install |
|---|---|---|
| **lazygit** | Interactive terminal Git UI | `winget install --id JesseDuffield.lazygit -e` |
| **fd** | Fast file discovery; fzf-lua can use it when available | `winget install --id sharkdp.fd -e` |

Lazygit is a standalone tool, not a configured Neovim plugin or keybinding in this setup. Run `lazygit` from a terminal in your project, or use `:terminal lazygit` inside Neovim.

### Language support (install for the languages you use)

The LSP client is built into Neovim; **language-server executables are separate installations**. Plugins do not install them automatically.

| Tool | Needed for | Install |
|---|---|---|
| Node.js LTS + npm | Running TS/JS, HTML, CSS, ESLint, and YAML servers | `winget install --id OpenJS.NodeJS.LTS -e` |
| vtsls + TypeScript | TypeScript / JavaScript LSP | `npm install -g @vtsls/language-server typescript` |
| VS Code language servers | HTML / CSS / ESLint LSP | `npm install -g vscode-langservers-extracted` |
| YAML language server | YAML LSP | `npm install -g yaml-language-server` |
| .NET SDK 8+ | Running the C# server; use a newer SDK if the installed server requires it | [Download .NET SDK](https://dotnet.microsoft.com/download) |
| Roslyn language server | C# LSP via roslyn.nvim | `dotnet tool install -g roslyn-language-server` |
| marksman | Markdown LSP | `scoop install marksman` or [releases](https://github.com/artempyanykh/marksman/releases) |
| lua-language-server | Lua LSP | `scoop install lua-language-server` or [releases](https://github.com/LuaLS/lua-language-server/releases) |

For .NET global tools, ensure `%USERPROFILE%\.dotnet\tools` is on PATH. Run `dotnet tool update -g roslyn-language-server` to update an existing installation.

External formatters such as **stylua**, **prettierd**, and **shfmt** are optional and are **not wired into this config**. Installing them alone does not enable formatting; the current setup relies on language-server formatting where supported.

### Treesitter parsers

Use `:TSInstall typescript css html c_sharp` inside Neovim to add language parsers. If parser installation needs to compile from source on Windows, install:

- **tree-sitter CLI:** `npm install -g tree-sitter-cli` (version 0.22 or newer).
- **Visual Studio Build Tools:** the **Desktop development with C++** workload, including MSVC and a Windows SDK.

For source builds, launch Neovim from an **x64 Native Tools Command Prompt** so the compiler is available.

### Verify your installation

```powershell
nvim --version
git --version
fzf --version
rg --version
# Optional tools / language runtimes:
lazygit --version
fd --version
node --version
npm --version
dotnet --info
```

Inside Neovim, use `:checkhealth`, `:checkhealth fzf-lua`, and `:checkhealth vim.lsp` to diagnose missing tools. Open a source file and run `:checkhealth vim.lsp` to inspect attached language servers.

## Usage

Neovim uses this config by default when the repo is cloned to `~\AppData\Local\nvim` (checkout this branch). Your old setup stays on the `windows` branch.

First start: `vim.pack.add` clones plugins automatically; accept any installation prompts. Install the language parsers you need using the Treesitter instructions above and wait for installation to finish before expecting highlighting.

### Everyday shortcuts

- `Space e` — toggle the Neo-tree file explorer.
- `Space Space` — find files with fzf-lua.
- `Space f f` — search project text with fzf-lua and ripgrep.
- `Space f b` — switch buffers.

The default colourscheme is **VS Code Dark** (`vscode.nvim`).

### Trying the UI without a Nerd Font

In `conf.d/40-plugin-config.lua`, `local use_nerd_font = false` enables the font-free trial. Restart Neovim and try `Space e`, `Space Space`, and the which-key popup using a regular terminal font (for example, Consolas).

The trial hides fzf-lua icons, uses text symbols in Neo-tree and which-key, and disables Markdown rendering decorations. Colours, borders, highlighting, and plugin installations are unchanged. Neo-tree Git labels are `A` added, `D` deleted, `M` modified, `R` renamed, `?` untracked, `!` ignored, `U` unstaged, `S` staged, and `C` conflict.

To restore the original appearance, set **`local use_nerd_font = true`**, select your Nerd Font in the terminal, and restart Neovim. No plugins need reinstalling.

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
