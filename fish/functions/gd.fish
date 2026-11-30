function gd --wraps='git -c diff.external=difft diff' --description 'alias gd git -c diff.external=difft diff'
    git -c diff.external=difft diff $argv
end
