function extract
    switch $argv[1]
        case '*.tar.gz'
            tar -xzf $argv[1]
        case '*.zip'
            unzip $argv[1]
        case '*.tar.bz2'
            tar -xjf $argv[1]
    end
end
