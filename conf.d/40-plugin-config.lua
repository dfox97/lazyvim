-- 40-plugin-config.lua — setup calls for plugins that need more than defaults.
-- Set to false and restart to try the UI without Nerd Font icons.
local use_nerd_font = true

local ok, err = pcall(function()
  -- VS Code dark theme
  vim.o.background = "dark"
  require("vscode").setup({})
  vim.cmd.colorscheme("vscode")

  -- gitsigns
  require("gitsigns").setup()

  -- which-key
  local plain_keys = {}
  for _, key in ipairs({ "Up", "Down", "Left", "Right", "C", "M", "D", "S", "CR", "Esc",
    "ScrollWheelDown", "ScrollWheelUp", "NL", "BS", "Space", "Tab",
    "F1", "F2", "F3", "F4", "F5", "F6", "F7", "F8", "F9", "F10", "F11", "F12" }) do
    plain_keys[key] = key .. " "
  end
  require("which-key").setup(use_nerd_font and {} or {
    icons = { mappings = false, breadcrumb = ">", separator = "->", keys = plain_keys },
  })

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
  require("fzf-lua").setup({
    fzf_bin = fzf_bin ~= "" and fzf_bin or nil,
    -- Derive fzf's terminal colours from the active Neovim theme.
    fzf_colors = true,
    file_icons = use_nerd_font,
    git_icons = use_nerd_font,
    color_icons = use_nerd_font,
    winopts = {
      height = 0.85,
      width = 0.85,
      border = "rounded",
      preview = { border = "rounded" },
    },
  })

  -- Neo-tree: themed sidebar with file icons and Git status.
  require("neo-tree").setup({
    close_if_last_window = true,
    default_component_configs = use_nerd_font and {} or {
      indent = { expander_collapsed = ">", expander_expanded = "v" },
      icon = {
        folder_closed = ">", folder_open = "v", folder_empty = ">",
        folder_empty_open = "v", default = "-", selected = "*",
        -- Override the provider so the installed devicons plugin is not used.
        provider = function() end,
      },
      git_status = {
        symbols = {
          added = "A", deleted = "D", modified = "M", renamed = "R",
          untracked = "?", ignored = "!", unstaged = "U", staged = "S", conflict = "C",
        },
      },
      diagnostics = { symbols = { error = "E", warn = "W", info = "I", hint = "H" } },
    },
    popup_border_style = "rounded",
    window = { position = "left", width = 32 },
    filesystem = {
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
    },
  })

  -- render-markdown
  -- Show ordinary Markdown during the trial rather than icon-based decorations.
  require("render-markdown").setup({ enabled = use_nerd_font })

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
