fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.rbenv/shims"
fish_add_path /opt/homebrew/bin /opt/homebrew/sbin
set -gx PATH "$HOME/.cargo/bin" $PATH
set -gx MISE_FISH_AUTO_ACTIVATE 0
fish_add_path "$HOME/.local/share/mise/shims"

if status is-interactive
    starship init fish | source
    fish_add_path /Applications/WezTerm.app/Contents/MacOS
    set -gx HOMEBREW_GITHUB_API_TOKEN (cat ~/.gh_token 2>/dev/null; or gh auth token | tee ~/.gh_token)

    # Machine-local secrets (gitignored)
    if test -f ~/.config/fish/secrets.fish
        source ~/.config/fish/secrets.fish
    end

    direnv hook fish | source
end

# opencode
fish_add_path "$HOME/.opencode/bin"

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
set --export --prepend PATH "$HOME/.rd/bin"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# Added by LM Studio CLI (lms)
set -gx PATH $PATH "$HOME/.lmstudio/bin"
# End of LM Studio CLI section


# Added by Antigravity CLI installer
set -gx PATH "$HOME/.local/bin" $PATH

# >>> grok installer >>>
fish_add_path $HOME/.grok/bin
# <<< grok installer <<<

set -q MISE_DATA_DIR; or set -gx MISE_DATA_DIR "$HOME/.local/share/mise"; fish_add_path -g "$MISE_DATA_DIR/shims" # mise shims

# Machine-local work setup (gitignored)
test -f ~/.config/fish/work/config.fish; and source ~/.config/fish/work/config.fish
