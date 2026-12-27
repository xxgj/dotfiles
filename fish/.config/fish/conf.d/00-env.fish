# xdg
set --export XDG_CONFIG_HOME "$HOME/.config"

# ripgrep reads its options from this file when the variable is set.
if test -f "$HOME/.ripgreprc"
    set --export RIPGREP_CONFIG_PATH "$HOME/.ripgreprc"
end

# brew first so tools it installs resolve; conf.d runs before config.fish
switch (uname)
case Linux
    test -x /home/linuxbrew/.linuxbrew/bin/brew; and /home/linuxbrew/.linuxbrew/bin/brew shellenv | source
case Darwin
    test -x /opt/homebrew/bin/brew; and /opt/homebrew/bin/brew shellenv | source
end

# path
fish_add_path --global --move --path "$HOME/.cargo/bin"
fish_add_path --global --move --path "$HOME/.local/bin"

# editor
set -gx EDITOR nvim

# greeting
set -gx fish_greeting
