# git-tools

Small git subcommands. Each script in `bin/` named `git-<name>` can be run as `git <name>`.

## Install

```sh
git clone https://github.com/scalos/git-tools ~/code/git-tools
~/code/git-tools/install.sh
```

`install.sh` symlinks everything in `bin/` into `~/.local/bin`. If that directory isn't on your `PATH`, the script says so; add this to your shell config:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

Because they're symlinks, a `git pull` in the repo updates the installed commands. Re-run `install.sh` only when a new script is added.

## Commands

### `git prune-gone`

Fetches with `--prune`, then deletes local branches whose upstream branch was deleted on the remote (for example, after a PR is merged and its branch removed).

```sh
git prune-gone        # delete gone branches that are fully merged (git branch -d)
git prune-gone -n     # dry run: list what would be deleted
git prune-gone -f     # also delete unmerged branches (git branch -D)
```

| Option | Description |
| --- | --- |
| `-n`, `--dry-run` | Show what would be deleted without deleting anything |
| `-f`, `--force` | Force-delete branches even if they aren't fully merged |
| `-h`, `--help` | Print usage |

The currently checked-out branch is always skipped. Without `-f`, unmerged branches are kept and reported.
