# xdg
set --export XDG_CONFIG_HOME "$HOME/.config"

# ripgrep reads its options from this file when the variable is set.
if test -f "$HOME/.ripgreprc"
    set --export RIPGREP_CONFIG_PATH "$HOME/.ripgreprc"
end

# editor
set -gx EDITOR nvim

# greeting
set -gx fish_greeting
