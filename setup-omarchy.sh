#!/usr/bin/env bash
set -euo pipefail

DOTFILES="${DOTFILES:-$HOME/.dotfiles}"
BACKUP_ROOT="${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles-backups/$(date +%Y%m%d-%H%M%S)-$$"

if [[ ! -d "$DOTFILES" ]] || [[ ! -f "$DOTFILES/nvim/init.lua" ]]; then
  echo "Expected the dotfiles repository at: $DOTFILES" >&2
  exit 1
fi

if ! command -v omarchy >/dev/null 2>&1; then
  echo "This setup is intended for Omarchy, but the omarchy command was not found." >&2
  exit 1
fi

backup_and_link() {
  local source_path="$1"
  local target_path="$2"
  local relative_target="${target_path#"$HOME"/}"

  mkdir -p "$(dirname "$target_path")"

  if [[ -L "$target_path" ]] && [[ "$(readlink -f "$target_path")" == "$(readlink -f "$source_path")" ]]; then
    echo "  already linked: $target_path"
    return
  fi

  if [[ -e "$target_path" || -L "$target_path" ]]; then
    mkdir -p "$BACKUP_ROOT/$(dirname "$relative_target")"
    mv "$target_path" "$BACKUP_ROOT/$relative_target"
    echo "  backed up:     $target_path"
  fi

  ln -s "$source_path" "$target_path"
  echo "  linked:        $target_path -> $source_path"
}

echo "==> Installing the small set of missing, portable tools"
omarchy pkg add fish difftastic direnv mosh tree

echo "==> Linking portable configurations"
backup_and_link "$DOTFILES/nvim" "$HOME/.config/nvim"
backup_and_link "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"
backup_and_link "$DOTFILES/starship/starship.toml" "$HOME/.config/starship.toml"

# Link Fish piece-by-piece. fish_variables is deliberately excluded because it
# contains machine-specific universal variables from macOS.
if [[ -L "$HOME/.config/fish" ]]; then
  mkdir -p "$BACKUP_ROOT/.config"
  mv "$HOME/.config/fish" "$BACKUP_ROOT/.config/fish"
  mkdir -p "$HOME/.config/fish"
  echo "  backed up:     $HOME/.config/fish"
fi
backup_and_link "$DOTFILES/fish/config.omarchy.fish" "$HOME/.config/fish/config.fish"
backup_and_link "$DOTFILES/fish/functions" "$HOME/.config/fish/functions"
backup_and_link "$DOTFILES/fish/completions" "$HOME/.config/fish/completions"
backup_and_link "$DOTFILES/fish/conf.d" "$HOME/.config/fish/conf.d"

if command -v herdr >/dev/null 2>&1; then
  backup_and_link "$DOTFILES/herdr/config.toml" "$HOME/.config/herdr/config.toml"
  backup_and_link "$DOTFILES/herdr/focus-workspace-position" "$HOME/.config/herdr/focus-workspace-position"
fi

echo "==> Installing Tmux Plugin Manager"
if [[ -e "$HOME/.tmux/plugins/tpm" && ! -d "$HOME/.tmux/plugins/tpm/.git" ]]; then
  mkdir -p "$BACKUP_ROOT/.tmux/plugins"
  mv "$HOME/.tmux/plugins/tpm" "$BACKUP_ROOT/.tmux/plugins/tpm"
  echo "  backed up invalid TPM path: $HOME/.tmux/plugins/tpm"
fi

if [[ ! -d "$HOME/.tmux/plugins/tpm/.git" ]]; then
  mkdir -p "$HOME/.tmux/plugins"
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
else
  echo "  already installed: $HOME/.tmux/plugins/tpm"
fi

echo "==> Installing configured tmux plugins"
"$HOME/.tmux/plugins/tpm/bin/install_plugins"

fish_path="$(command -v fish)"
if ! grep -Fxq "$fish_path" /etc/shells; then
  echo "==> Registering Fish as a login shell (sudo may prompt)"
  printf '%s\n' "$fish_path" | sudo tee -a /etc/shells >/dev/null
fi

account_shell="$(getent passwd "$(id -un)" | cut -d: -f7)"
if [[ "$account_shell" != "$fish_path" ]]; then
  echo "==> Setting Fish as the default shell"
  chsh -s "$fish_path"
fi

echo "==> Validating configuration"
fish --no-execute "$HOME/.config/fish/config.fish"

echo
echo "Setup complete. Start a new terminal session to use Fish."
if [[ -d "$BACKUP_ROOT" ]]; then
  echo "Replaced files were backed up under: $BACKUP_ROOT"
fi
