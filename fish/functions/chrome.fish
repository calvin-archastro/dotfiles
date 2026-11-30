function chrome --description "Open Google Chrome in a new window, optionally with a URL"
    open -na "Google Chrome" --args --new-window --profile-directory="Profile 1" $argv
end
