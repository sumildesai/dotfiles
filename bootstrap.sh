#!/usr/bin/env bash
# Recreate the terminal setup on a fresh Mac. Safe to re-run.
set -euo pipefail
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# 1. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 2. Shell + terminal packages
brew bundle --file="$DOTFILES/Brewfile.terminal"

# 3. oh-my-zsh (unattended, keep our .zshrc)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# 4. oh-my-zsh plugin not bundled with oh-my-zsh
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
[ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ] ||
  git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

# 5. tmux plugin manager
[ -d "$HOME/.tmux/plugins/tpm" ] ||
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

# 6. Link configs (move aside any real files stow would conflict with)
for f in .zshrc .vimrc; do
  [ -f "$HOME/$f" ] && [ ! -L "$HOME/$f" ] && mv "$HOME/$f" "$HOME/$f.pre-dotfiles"
done
mkdir -p "$HOME/.config"
cd "$DOTFILES" && stow zsh vim tmux ghostty

# 7. Machine-local overrides
[ -f "$HOME/.zshrc.local" ] || printf '# Machine-specific settings (not tracked)\n' > "$HOME/.zshrc.local"

echo "Done. Open a new terminal; in tmux press Ctrl-Space then I to install tmux plugins."
