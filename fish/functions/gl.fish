function gl --wraps='git -c diff.external=difft log -p --ext-diff' --description 'alias gl git -c diff.external=difft log -p --ext-diff'
    git -c diff.external=difft log -p --ext-diff $argv
end
