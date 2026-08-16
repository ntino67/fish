function repo
    if test -n "$argv[1]"
        set match (fd --min-depth 3 --max-depth 3 --type d . ~/workspace | grep "$argv[1]" | head -1)
    else
        set match (fd --min-depth 3 --max-depth 3 --type d . ~/workspace | fzf)
    end

    if test -n "$match"
        cd $match
        set session_name (basename $match)
        if set -q TMUX
            tmux new-session -d -s $session_name -c $match 2>/dev/null
            tmux switch-client -t $session_name
        else
            tmux new-session -A -s $session_name -c $match
        end
    else
        echo "No repo found matching '$argv[1]'"
    end
end
