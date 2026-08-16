complete -c repo -f -a "(fd --min-depth 3 --max-depth 3 --type d . ~/workspace | xargs -I{} basename {})" -d "Jump to Repo"
