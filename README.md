# dotfiles

Personal configuration files for `tmux`, `nvim`, and `pi`.

## Install

```bash
git clone git@github.com:andersthuesen/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` symlinks each config into place and backs up any existing files with a `.backup.<timestamp>` suffix.

## Managed configs

| Repo path | Target |
| --- | --- |
| `tmux/.tmux.conf` | `~/.tmux.conf` |
| `nvim/` | `~/.config/nvim` |
| `pi/settings.json` | `~/.pi/agent/settings.json` |
