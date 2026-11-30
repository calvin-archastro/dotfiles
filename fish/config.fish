fish_add_path "$HOME/.local/bin"
fish_add_path /opt/homebrew/bin /opt/homebrew/sbin
set -gx PATH "$HOME/.cargo/bin" $PATH
set -gx MISE_FISH_AUTO_ACTIVATE 0
fish_add_path "$HOME/.local/share/mise/shims"

if status is-interactive
    set -g fish_prompt_pwd_dir_length 0
    # Pure fish prompt — no external binary, near-instant render
    function fish_prompt
        set -l last_status $status
        set -l cwd (prompt_pwd)
        set -l branch (command git symbolic-ref --short HEAD 2>/dev/null)

        # directory
        set_color cyan --bold
        printf '%s' $cwd

        # git branch + dirty state
        if test -n "$branch"
            set_color magenta --bold
            printf ' on  %s' $branch
            # check for dirty worktree (fast with fsmonitor)
            if not command git diff --quiet HEAD 2>/dev/null
                set_color red --bold
                printf ' [!]'
            end
        end

        # cmd duration (fish built-in, in ms)
        if test "$CMD_DURATION" -gt 2000 2>/dev/null
            set_color yellow
            printf ' took %ss' (math --scale=0 $CMD_DURATION / 1000)
        end

        printf '\n'

        # prompt character
        if test $last_status -eq 0
            set_color green --bold
        else
            set_color red --bold
        end
        printf '❯ '
        set_color normal
    end

    function fish_right_prompt
    end
    fish_add_path /Applications/WezTerm.app/Contents/MacOS
    set -gx HOMEBREW_GITHUB_API_TOKEN (cat ~/.gh_token 2>/dev/null; or gh auth token | tee ~/.gh_token)

    # Machine-local secrets (gitignored)
    if test -f ~/.config/fish/secrets.fish
        source ~/.config/fish/secrets.fish
    end

    direnv hook fish | source
end

# opencode
fish_add_path /Users/calvin/.opencode/bin

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
set --export --prepend PATH "/Users/calvin/.rd/bin"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /Users/calvin/.lmstudio/bin
# End of LM Studio CLI section


# Added by Antigravity CLI installer
set -gx PATH "/Users/calvin/.local/bin" $PATH

# >>> grok installer >>>
fish_add_path $HOME/.grok/bin
# <<< grok installer <<<

set -q MISE_DATA_DIR; or set -gx MISE_DATA_DIR "$HOME/.local/share/mise"; fish_add_path -g "$MISE_DATA_DIR/shims" # mise shims

# Machine-local work setup (gitignored)
test -f ~/.config/fish/work/config.fish; and source ~/.config/fish/work/config.fish
