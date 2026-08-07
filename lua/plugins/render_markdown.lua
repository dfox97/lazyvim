return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
    opts = {
      preset = "lazy",
      heading = {
        width = "block",
      },
      checkbox = {
        enabled = true,
      },
    },
  },
}
