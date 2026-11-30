fish_add_path "$HOME/.local/bin"
test -d "$HOME/.cargo/bin"; and fish_add_path "$HOME/.cargo/bin"
set -gx MISE_FISH_AUTO_ACTIVATE 0
test -d "$HOME/.local/share/mise/shims"; and fish_add_path "$HOME/.local/share/mise/shims"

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

    # Machine-local secrets (gitignored)
    if test -f ~/.config/fish/secrets.fish
        source ~/.config/fish/secrets.fish
    end

    command -q direnv; and direnv hook fish | source
end

# opencode
test -d "$HOME/.opencode/bin"; and fish_add_path "$HOME/.opencode/bin"

# bun
set --export BUN_INSTALL "$HOME/.bun"
set --export PATH $BUN_INSTALL/bin $PATH
