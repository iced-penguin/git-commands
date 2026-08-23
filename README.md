# git-commands

## Install

To install all the commands:

```bash
./install.sh
```

## Commands

- `git-br`: Remove stale branches that are already deleted on the remote.
- `git-co`: Checkout a branch interactively or switch to a target branch quickly.
- `git-root`: Print the root directory of the current Git repository.
- `git-sync`: Merge a specified branch into the current branch.
- `git-wt`: List, add, and select Git worktrees for switching between workspaces.

## Recommended usage for worktrees

`git wt` is useful, but it is recommended to set it up so you can move between worktrees by combining `cd` with `git wt s`.

Example zsh configuration (.zshrc):

```zsh
function wt() {
  local -r dir=$(git wt s)
  if [ -z "$dir" ]; then
    return 1
  fi
  cd "$dir" || return 1
}
```
