local M = {}

--- Detect the repository's base/default branch.
--- Prefers the remote default (origin/HEAD), then common local branch names.
--- @return string? ref e.g. "origin/develop" or "main"
function M.base_branch()
  local head = vim.fn.systemlist({ "git", "symbolic-ref", "--quiet", "--short", "refs/remotes/origin/HEAD" })
  if vim.v.shell_error == 0 and head[1] and head[1] ~= "" then
    return head[1]
  end

  for _, name in ipairs({ "main", "master", "develop", "dev" }) do
    vim.fn.system({ "git", "rev-parse", "--verify", "--quiet", name .. "^{commit}" })
    if vim.v.shell_error == 0 then
      return name
    end
  end

  return nil
end

--- Resolve the commit this branch diverged from.
--- @param base string
--- @return string
function M.merge_base(base)
  local mb = vim.fn.systemlist({ "git", "merge-base", base, "HEAD" })
  if vim.v.shell_error == 0 and mb[1] and mb[1] ~= "" then
    return mb[1]
  end
  return base
end

--- Open an fzf-lua picker of every path changed on the current branch vs its
--- base branch. Staged and unstaged changes are both included (a diff against
--- the merge-base is staging-agnostic), plus untracked files so new docs etc.
--- show up too.
function M.diff_branch()
  local base = M.base_branch()
  if not base then
    vim.notify("Could not detect a base branch for this repo", vim.log.levels.WARN)
    return
  end

  -- Single commit, because fzf-lua validates the ref with `git rev-parse
  -- --verify` and rejects `base...HEAD` ranges.
  local ref = M.merge_base(base)

  -- Tracked changes (staged + unstaged) vs the merge-base, plus untracked files.
  local cmd = table.concat({
    "git --no-pager diff --color=always --name-only " .. ref,
    "git ls-files --others --exclude-standard",
  }, "; ")

  -- Files present in the base ref diff against it; new/untracked files render
  -- as a whole added file.
  local preview = table.concat({
    "git cat-file -e " .. ref .. ":{file} 2>/dev/null",
    "&& git diff --color=always " .. ref .. " -- {file}",
    "|| git diff --color=always --no-index /dev/null {file}",
  }, " ")

  require("fzf-lua").git_diff({ ref = ref, cmd = cmd, preview = preview })
end

return M
