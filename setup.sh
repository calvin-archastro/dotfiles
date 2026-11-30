#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/.dotfiles"

echo "==> Setting up environment from $DOTFILES"

# -- Homebrew ------------------------------------------------------------------
if ! command -v brew &>/dev/null; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Core tools
FORMULAS=(
  bat
  difftastic
  direnv
  fd
  fish
  gh
  mosh
  neovim
  ripgrep
  starship
  tmux
  tree
)

CASKS=(
  aerospace
  cmux
  codex
)

echo "==> Installing brew formulas..."
brew install "${FORMULAS[@]}"

echo "==> Installing brew casks..."
brew install --cask "${CASKS[@]}"

# -- Claude Code ---------------------------------------------------------------
if ! command -v claude &>/dev/null; then
  echo "==> Installing Claude Code..."
  npm install -g @anthropic-ai/claude-code
fi


# -- TPM (Tmux Plugin Manager) -------------------------------------------------
if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
  echo "==> Installing TPM..."
  git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
fi

# -- Symlinks ------------------------------------------------------------------
link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    echo "    Backing up existing $dst -> ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi
  ln -s "$src" "$dst"
  echo "    $dst -> $src"
}

echo "==> Creating symlinks..."

# Fish — symlink the whole directory
mkdir -p "$HOME/.config"
link "$DOTFILES/fish" "$HOME/.config/fish"

# Neovim
link "$DOTFILES/nvim" "$HOME/.config/nvim"

# Ghostty (used by cmux)
mkdir -p "$HOME/.config/ghostty"
link "$DOTFILES/ghostty/config" "$HOME/.config/ghostty/config"

# AeroSpace
link "$DOTFILES/aerospace/.aerospace.toml" "$HOME/.aerospace.toml"

# tmux
link "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"

# WezTerm
link "$DOTFILES/wezterm/.wezterm.lua" "$HOME/.wezterm.lua"

# Starship
mkdir -p "$HOME/.config"
link "$DOTFILES/starship/starship.toml" "$HOME/.config/starship.toml"

# Herdr
mkdir -p "$HOME/.config/herdr"
link "$DOTFILES/herdr/config.toml" "$HOME/.config/herdr/config.toml"
link "$DOTFILES/herdr/focus-workspace-position" "$HOME/.config/herdr/focus-workspace-position"

# gih: gh against github.com (GH_HOST is set to Stripe's GHE by default)
mkdir -p "$HOME/.local/bin"
link "$DOTFILES/bin/gih" "$HOME/.local/bin/gih"

# -- cmux CLI ------------------------------------------------------------------
if [ -x "/Applications/cmux.app/Contents/MacOS/cmux" ]; then
  mkdir -p "$HOME/.local/bin"
  link "/Applications/cmux.app/Contents/MacOS/cmux" "$HOME/.local/bin/cmux"
  echo "==> cmux CLI linked"
fi

# -- Fish as default shell -----------------------------------------------------
FISH_PATH="$(which fish 2>/dev/null || echo /opt/homebrew/bin/fish)"
if ! grep -qF "$FISH_PATH" /etc/shells 2>/dev/null; then
  echo "==> Adding fish to /etc/shells (needs sudo)..."
  echo "$FISH_PATH" | sudo tee -a /etc/shells >/dev/null
fi
if [ "$SHELL" != "$FISH_PATH" ]; then
  echo "==> Setting fish as default shell..."
  chsh -s "$FISH_PATH"
fi

echo "==> Done! Restart your terminal to pick up all changes."
