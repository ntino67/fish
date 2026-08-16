function backup
    cp $argv[1] $argv[1].(date +%Y%m%d_%H%M%S).bak
end
