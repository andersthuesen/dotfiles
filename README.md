# dotfiles

Personal configuration files for `tmux`, `nvim`, `pi`, `ghostty`, `fish`, `zed`, `git`, `gh`, and `zsh`.

## Install

```bash
git clone git@github.com:andersthuesen/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` symlinks each config into place and backs up any existing files with a `.backup.<timestamp>` suffix.

If using `fish` on a new machine, install [fisher](https://github.com/jorgebucaran/fisher) and run `fisher update` to restore plugins from `fish_plugins`.

## Managed configs

| Repo path | Target |
| --- | --- |
| `tmux/.tmux.conf` | `~/.tmux.conf` |
| `nvim/` | `~/.config/nvim` |
| `pi/settings.json` | `~/.pi/agent/settings.json` |
| `ghostty/config`, `ghostty/shaders/` | `~/.config/ghostty/{config,shaders}` |
| `fish/config.fish`, `fish/fish_plugins`, `fish/functions/*` | `~/.config/fish/...` |
| `zed/{settings,keymap,tasks}.json` | `~/.config/zed/{settings,keymap,tasks}.json` |
| `git/.gitconfig`, `git/ignore` | `~/.gitconfig`, `~/.config/git/ignore` |
| `gh/config.yml` | `~/.config/gh/config.yml` |
| `zsh/.zshrc`, `zsh/.zprofile` | `~/.zshrc`, `~/.zprofile` |
