function rebase --wraps='git fetch && git rebase origin/main' --description 'alias rebase git fetch && git rebase origin/main'
    git fetch && git rebase origin/main $argv
end
