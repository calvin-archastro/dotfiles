function plan --description 'New dated plan doc in docs/plans and open in editor'
    if test (count $argv) -eq 0
        echo "Usage: plan <title words...>" >&2
        return 1
    end

    set -l title (string join ' ' $argv | string trim)
    if test -z "$title"
        echo "Usage: plan <title words...>" >&2
        return 1
    end

    # slug: lowercase, spaces -> hyphens, strip unsafe chars, collapse repeats
    set -l slug (string join ' ' $argv | string lower | string replace -ra '\s+' '-' | string replace -ra '[^a-z0-9_-]' '' | string replace -ra -- '-+' '-')
    set slug (string trim -c '-' -- $slug)
    if test -z "$slug"
        echo "plan: could not derive a filename from that title" >&2
        return 1
    end

    set -l datestr (date +%F)
    set -l root (command git rev-parse --show-toplevel 2>/dev/null; or pwd)
    set -l dir "$root/docs/plans"
    command mkdir -p "$dir"

    set -l file "$dir/$datestr-$slug.md"
    if test -f "$file"
        echo "Exists: $file"
    else
        printf '# %s\n\nDate: %s\n\n' "$title" "$datestr" >"$file"
        echo "Created: $file"
    end

    set -l editor $EDITOR
    if test -z "$editor"
        set editor $VISUAL
    end
    if test -z "$editor"
        set editor nvim
    end
    command $editor "$file"
end
