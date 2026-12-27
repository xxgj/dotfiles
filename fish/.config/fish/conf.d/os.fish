status is-interactive; or return

switch (uname)
case Linux
    if command -q pacman
        abbr --add clean 'sudo paccache -r && sudo pacman -Qqd | sudo pacman -Rsu -'
        abbr --add p 'sudo pacman'
    end
case Darwin
    # brew update/upgrade via TUNA mirror (connecting to VPN might be easier)
    abbr --add bup 'export HOMEBREW_API_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api";
    export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles";
    export HOMEBREW_BREW_GIT_REMOTE="https://mirrors.tuna.tsinghua.edu.cn/git/homebrew/brew.git";
    brew update && brew upgrade'
end
