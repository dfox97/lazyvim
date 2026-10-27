-- 30-lsp.lua — native vim.lsp.config/vim.lsp.enable, with nvim-lspconfig v2 as pure
-- config provider (its lsp/*.lua files are read automatically by vim.lsp.config).
-- Servers must be on PATH; existing Mason-installed servers are reused via their
-- package paths below (no Mason runtime, just the files).
local mason = vim.fn.stdpath("data") .. "/mason"

-- Resolve a Mason package's JS entry to a node command (Windows .cmd shims are
-- unreliable under vim.lsp jobstart).
local function mason_node(pkg, rel)
  local path = vim.fs.normalize(mason .. "/packages/" .. pkg .. "/" .. rel)
  if vim.uv.fs_stat(path) then
    return { "node", path }
  end
end

-- vtsls (TS/JS): mason package entry
local vtsls_cmd = mason_node("vtsls", "node_modules/@vtsls/language-server/bin/vtsls.js")
if vtsls_cmd then
  table.insert(vtsls_cmd, "--stdio")
  vim.lsp.config("vtsls", { cmd = vtsls_cmd })
end

-- Angular: mason package entry (probe locations point at the package)
local angular_pkg = mason .. "/packages/angular-language-server"
if vim.uv.fs_stat(angular_pkg) then
  local lib = angular_pkg .. "/node_modules/@angular/language-server"
  vim.lsp.config("angularls", {
    cmd = {
      "node",
      lib .. "/bin/ngserver",
      "--stdio",
      "--tsProbeLocations",
      lib,
      "--ngProbeLocations",
      lib,
    },
  })
end

-- roslyn.nvim (C#) handles its own cmd via dotnet tool on PATH
vim.lsp.config("roslyn", {})

vim.lsp.config("marksman", {
  filetypes = { "markdown", "markdown.mdx", "mdx" },
})

-- Self-contained LSP binaries: drop executables into stdpath("data")/bin (no Mason needed)
local bin_dir = vim.fn.stdpath("data") .. "/bin"
if vim.uv.fs_stat(bin_dir) then
  vim.env.PATH = bin_dir .. ";" .. vim.env.PATH
end

-- Servers with no overrides: configs come straight from nvim-lspconfig v2.
-- eslint: restrict filetypes (ported from old config)
vim.lsp.config("eslint", {
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
})

local servers = {
  "vtsls",
  "html",
  "cssls",
  "eslint",
  "angularls",
  "nxls",
  "marksman",
  "roslyn",
  "lua_ls",
  "yamlls",
}

-- Enable on FileType, only if the server binary actually exists.
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    local ft_map = {
      typescript = "vtsls",
      typescriptreact = "vtsls",
      typescriptreact = "vtsls",
      javascript = "vtsls",
      javascriptreact = "vtsls",
      vue = "vtsls",
      html = "html",
      htmlangular = "angularls",
      css = "cssls",
      scss = "cssls",
      less = "cssls",
      json = "nxls",
      jsonc = "nxls",
      markdown = "marksman",
      mdx = "marksman",
      cs = "roslyn",
      lua = "lua_ls",
      yaml = "yamlls",
    }
    local server = ft_map[args.match]
    if not server then
      return
    end
    -- Only enable if config exists (from lspconfig or overrides above)
    local cfg = vim.lsp.config[server]
    if cfg and (cfg.cmd or package.loaded["lspconfig"] or vim.lsp.config._configs) then
      vim.lsp.enable(server)
    end
  end,
})

-- LSP keymaps on attach
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = "LSP: " .. desc })
    end
    map("gd", vim.lsp.buf.definition, "Goto Definition")
    map("gD", vim.lsp.buf.declaration, "Goto Declaration")
    map("gr", vim.lsp.buf.references, "References")
    map("K", vim.lsp.buf.hover, "Hover")
    map("<leader>rn", vim.lsp.buf.rename, "Rename")
    map("<leader>ca", vim.lsp.buf.code_action, "Code Action")
  end,
})
