# Dotfiles

This repository contains my personal configuration files (dotfiles) for tools like tmux, zsh, and others. These dotfiles are organized to be easily managed using the [GNU Stow](https://www.gnu.org/software/stow/) utility.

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

3. **Stow a package** (e.g., for zsh or tmux):
	```sh
	stow zsh
	stow tmux
	```
	This will create symlinks for the configuration files in your home directory (e.g., `~/.zshrc`, `~/.tmux.conf`).

4. **Unstow a package** (to remove symlinks):
	```sh
	stow -D zsh
	stow -D tmux
	```

Repeat for any other configuration directories as needed.

---

For more details, see the [GNU Stow documentation](https://www.gnu.org/software/stow/manual/stow.html).