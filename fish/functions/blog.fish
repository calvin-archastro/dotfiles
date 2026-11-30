function blog --description 'Start a blog post in ~/blog and open it in stet: blog my post title'
    if test (count $argv) -eq 0
        echo "Usage: blog <post title>" >&2
        return 1
    end
    set -l title (string join ' ' -- $argv)
    # Lower-case, anything that is not a letter or a digit becomes a dash.
    set -l slug (string lower -- $title | string replace -ra '[^a-z0-9]+' '-' | string trim -c '-')
    if test -z "$slug"
        echo "blog: that title has nothing to name a file with" >&2
        return 1
    end
    set -l post ~/blog/(date +%Y-%m-%d)-$slug.md
    mkdir -p ~/blog
    if not test -e $post
        printf '# %s\n\n' $title >$post
    end
    stet $post
end
