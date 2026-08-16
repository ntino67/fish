# Generated for envman. Do not edit.
test -s ~/.config/envman/load.fish; and source ~/.config/envman/load.fish

zoxide init fish | source

starship init fish | source

set -gx PODMAN_COMPOSE_WARNING_LOGS false
