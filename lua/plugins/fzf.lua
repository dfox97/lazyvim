return {
  "ibhagwan/fzf-lua",
  cmd = "FzfLua",

  keys = {
    { "<leader>fD", "<cmd>FzfLua files cwd=%:p:h<cr>", desc = "Find Files in Current Dir" },
    -- Override LazyVim's `<leader>gd` (FzfLua git_diff vs HEAD) so it diffs
    -- the current branch against its base branch instead.
    {
      "<leader>gd",
      function()
        require("config.git").diff_branch()
      end,
      desc = "Git Diff (branch vs base)",
    },
  },
}
