# dotfiles

Personal shell, tmux, and Neovim configuration, designed to be portable across machines.

## Structure

- `bash/init.bash` — Entrypoint that sources the Bash modules below.
- `bash/prompt.bash` — Tokyo Night prompt (`PS1`/`PS2` alignment, Git branch indicator, `LS_COLORS`).
- `bash/fzf.bash` — Guarded `fzf` integration (no-op if missing; supports both `fzf --bash` on v0.48+ and legacy distro scripts).
- `bash/nvim.bash` — Sets `MANPAGER='nvim +Man!'` when `nvim` is installed.
- `tmux/tmux.conf` — Tokyo Night status bar, `Ctrl-a` prefix, vim-style pane navigation, and terminal feature settings.
- `nvim/init.lua` & `nvim/lazy-lock.json` — Neovim config with `lazy.nvim` and `snacks.nvim` picker.
- `install.sh` — Idempotent setup script that wires up `~/.bashrc` and symlinks `~/.tmux.conf` and `~/.config/nvim` (backing up existing files).

## Usage

Clone the repository and run `install.sh`:

```bash
git clone https://github.com/junyuan2077/dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh
```
