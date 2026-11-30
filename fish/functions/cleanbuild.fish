function cleanbuild --description "Remove rebuildable build artifacts under DIR (default: .)"
    set -l dir "."
    set -l dry_run 0
    set -l deep 0
    for a in $argv
        switch $a
            case -n --dry-run
                set dry_run 1
            case -a --all
                set deep 1
            case -h --help
                echo "Usage: cleanbuild [DIR] [--dry-run|-n] [--all|-a]"
                echo "  default: node_modules .next dist build out target .build DerivedData caches"
                echo "  --all:   also deletes .venv venv .chrome-profiles .chrome-shot-profile"
                return 0
            case '-*'
                echo "cleanbuild: unknown flag $a" >&2; return 1
            case '*'
                set dir $a
        end
    end

    if test "$dir" = "/" -o "$dir" = "$HOME"
        echo "cleanbuild: refusing to clean $dir" >&2; return 1
    end
    if not test -d "$dir"
        echo "cleanbuild: no such dir: $dir" >&2; return 1
    end

    set -l names node_modules .next dist build out target .build DerivedData \
        __pycache__ .pytest_cache .mypy_cache .ruff_cache \
        coverage .nyc_output .turbo .parcel-cache
    if test $deep -eq 1
        set -a names .venv venv .chrome-profiles .chrome-shot-profile
    end

    echo "== before: "(du -sh "$dir" | cut -f1)"  ($dir)"
    if test $dry_run -eq 1
        for n in $names
            find "$dir" -maxdepth 4 -type d -name "$n" -print 2>/dev/null | while read -l d
                echo "  would rm $d  ("(du -sh "$d" 2>/dev/null | cut -f1)")"
            end
        end
        return 0
    end
    for n in $names
        find "$dir" -maxdepth 4 -type d -name "$n" -prune -exec rm -rf {} + 2>/dev/null
    end
    find "$dir" -name '*.pyc' -delete 2>/dev/null
    echo "== after:  "(du -sh "$dir" | cut -f1)
end
