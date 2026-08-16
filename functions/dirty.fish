function dirty
    for repo in ~/workspace/*/*/*/
        if test -d "$repo/.git"
            set output (git -C $repo status --short)
            if test -n "$output"
                echo (basename $repo)
            end
        end
    end
end
