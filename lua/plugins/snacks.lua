return {
  {
    "folke/snacks.nvim",
    opts = {
      -- Neovim 0.12's Tree-sitter async parser currently breaks Snacks scope
      -- updates for some Markdown buffers. Keep the rest of Snacks enabled.
      scope = { enabled = false },
    },
  },
}
