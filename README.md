# Dotfiles

This repository contains my personal configuration files (dotfiles) for tools like tmux, zsh, and others. These dotfiles are organized to be easily managed using the [GNU Stow](https://www.gnu.org/software/stow/) utility.

## Quick start (new Mac)

```sh
git clone https://github.com/sumildesai/dotfiles ~/dotfiles && ~/dotfiles/bootstrap.sh
```

Installs Homebrew, `Brewfile.terminal` (stow, pure, thefuck, tmux, Ghostty), oh-my-zsh, zsh-syntax-highlighting and tpm, then stows `zsh vim tmux ghostty`.

## Usage with GNU Stow

GNU Stow is a symlink farm manager that makes it easy to manage your dotfiles by creating symbolic links in your home directory.

### Steps:

1. **Install Stow** (if not already installed):
	```sh
	brew install stow
	```

2. **Clone this repository** (if you haven't already):
	```sh
	git clone https://github.com/sumildesai/dotfiles.git
	cd dotfiles
	```

3. **Stow the packages** (each folder mirrors its location under `~`):
	```sh
	stow zsh vim tmux ghostty
	```
	| Package | Links |
	|---|---|
	| `zsh` | `~/.zshrc` |
	| `vim` | `~/.vimrc` |
	| `tmux` | `~/.config/tmux/tmux.conf` |
	| `ghostty` | `~/.config/ghostty/config` |

	Not stowed: `rectangle/RectangleConfig.json` (import in Rectangle → Settings → Import) and `scripts/` (machine-specific helpers).

4. **Prerequisites not managed here:** [oh-my-zsh](https://ohmyz.sh), `brew install pure thefuck stow`, and for tmux plugins:
	```sh
	git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm   # then prefix + I inside tmux
	```

5. **Machine-specific settings** go in `~/.zshrc.local` (sourced by `.zshrc`, not tracked).

6. **Unstow a package:** `stow -D <package>`

---

For more details, see the [GNU Stow documentation](https://www.gnu.org/software/stow/manual/stow.html).
