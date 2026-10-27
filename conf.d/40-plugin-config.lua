-- 40-plugin-config.lua — setup calls for plugins that need more than defaults.
local ok, err = pcall(function()
  -- gitsigns
  require("gitsigns").setup()

  -- which-key
  require("which-key").setup()

  -- ufo folding
  require("ufo").setup()

  -- fzf-lua: reuse the winget fzf fallback from old config
  local fzf_bin = vim.fn.exepath("fzf")
  if fzf_bin == "" and vim.fn.has("win32") == 1 then
    local matches = vim.fn.glob(
      vim.env.LOCALAPPDATA .. "/Microsoft/WinGet/Packages/junegunn.fzf_*/fzf.exe",
      false,
      true
    )
    fzf_bin = matches[1] or ""
  end
  require("fzf-lua").setup(fzf_bin ~= "" and { fzf_bin = fzf_bin } or {})

  -- render-markdown
  require("render-markdown").setup({})

  -- roslyn.nvim (C#): point at dotnet tool binary
  require("roslyn").setup({
    filewatching = "auto",
    broad_search = false,
  })

  -- blink.cmp
  require("blink.cmp").setup({
    fuzzy = { implementation = "prefer_rust_with_warning" },
    keymap = { preset = "super-tab" },
    completion = {
      list = { selection = { preselect = false, auto_insert = false } },
      menu = { border = "rounded" },
      documentation = { auto_show = false, window = { border = "rounded" } },
    },
  })
end)
if not ok then
  vim.schedule(function()
    vim.notify("plugin setup error: " .. tostring(err), vim.log.levels.WARN)
  end)
end
