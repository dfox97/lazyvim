return {
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      opts.sources = {
        default = { "lsp", "path", "snippets", "buffer" },
        providers = {},
      }
      opts.completion = {
        documentation = { auto_show = true },
      }
      opts.snippets = {
        preset = "default",
      }
      opts.keymap = {
        preset = "super-tab",
      }
      opts.appearance = opts.appearance or {}
      opts.appearance.kind_icons = vim.tbl_extend("force", opts.appearance.kind_icons or {}, LazyVim.config.icons.kinds)
      opts.fuzzy = { implementation = "prefer_rust_with_warning" }

      return opts
    end,
  },
}
