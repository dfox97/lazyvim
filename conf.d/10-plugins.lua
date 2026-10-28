-- 10-plugins.lua — every external plugin, declared with vim.pack (Neovim 0.12 built-in).
-- Updates: :PackUpdate (syncs lockfile via confirmation buffer). Lockfile: nvim-pack-lock.json
local pack = vim.pack

-- Parsers: nvim-treesitter `main` branch installs prebuilt parsers itself via TSInstall.
pack.add({
  -- Colour scheme
  { src = "https://github.com/Mofiqul/vscode.nvim" },

  -- File explorer and shared UI dependencies
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/MunifTanjim/nui.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = "v3.x" },

  -- UI / editing essentials
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/kevinhwang91/nvim-ufo" },
  { src = "https://github.com/kevinhwang91/promise-async" },
  { src = "https://github.com/folke/which-key.nvim" },
  { src = "https://github.com/ibhagwan/fzf-lua" },
  { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },

  -- Completion
  { src = "https://github.com/saghen/blink.cmp", version = "v1.10.2" },

  -- C# LSP wrapper (uses dotnet tool roslyn-language-server; not Mason)
  { src = "https://github.com/seblyng/roslyn.nvim" },

  -- Pure config provider: its lsp/*.lua files feed vim.lsp.config (v2 has no setup API)
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

-- LSP servers installed system-wide; names + commands in 30-lsp.lua.
-- Treesitter parsers: :TSInstall <lang> | :TSInstallSync <lang>
-- Formatting: uses LSP formatting by default; :ConformInfo not applicable (no conform).

-- Build hooks: blink.cmp ships a prebuilt binary; no compile needed with version pin.
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local kind = ev.data.kind
    if kind ~= "install" and kind ~= "update" then
      return
    end
    -- No plugin currently needs a post-install build (blink pinned to release asset).
  end,
})

-- Treesitter: enable parsers as they become available (installed via :TSInstall).
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    -- Main-branch treesitter enables per-filetype highlight via vim.treesitter.start
    pcall(vim.treesitter.start, args.buf)
  end,
})
