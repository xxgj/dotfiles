function ts --description "tmux window name suffix"
    tmux rename-window -t "$TMUX_PANE" "#{window_name}-$argv[1]"
end
