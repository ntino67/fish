if status is-interactive && not set -q TMUX
    tmux attach-session 2>/dev/null || tmux new-session -s main
end
