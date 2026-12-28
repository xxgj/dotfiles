status is-interactive; or return

# GPG
set --export GPG_TTY (tty)

# mise (tool versions, auto venv activation)
command -q mise; and mise activate fish | source

# edit command line in $EDITOR
bind ctrl-g edit_command_buffer

# fzf
command -q fzf; and fzf --fish | source
set -gx FZF_CTRL_R_OPTS '--wrap --wrap-sign "\t↳ "'

# kitty & tmux
if test "$TERM" = "xterm-kitty"; and command -q pacman; and command -q tmux
    exec tmux new -A -sARCH
end

# tmux & nvim (need to be executed at the end of the file)
if test "$TERM_PROGRAM" = "tmux" -a -z "$NVIM"; and command -q fd; and command -q fzf
    set -q project_fd_args; or set -g project_fd_args -d 1 . ~/projects
    set folder (fd -t d $project_fd_args -x echo {} | fzf --delimiter / --with-nth -1)

    if test -z "$folder"
        tmux kill-pane -t "$TMUX_PANE"
        return
    end

    set base (string split -r -m1 / $folder)[2]
    if string match -rq '[A-Z]' -- $base
        set base (string replace -ra '[^A-Z]' '' -- $base)
    end
    set win (tmux list-windows -F '#{window_index} #{window_name}' | awk -v b="$base" '{if($2==b){print $1; exit}}')
    if test -n "$win"
        tmux select-window -t "$win"
        tmux kill-pane -t "$TMUX_PANE"
    else
        tmux rename-window "$base"
        cd "$folder"
        exec nvim -c terminal $project_nvim_args
    end
end
