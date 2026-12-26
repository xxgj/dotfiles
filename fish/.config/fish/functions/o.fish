function o --description "tmux"
    pushd "$argv[1]"
    set base (string split -r -m1 / (pwd))[2]
    if string match -rq '[A-Z]' -- $base
        set base (string replace -ra '[^A-Z]' '' -- $base)
    end
    set worktree (string match -r --groups-only '/worktrees/([^/]+)' -- (pwd))
    if test -n "$worktree"
        set base "$base($worktree)"
    end
    # tmux neww "nvim -c 'terminal' -c 'tabnew | terminal claude' -c 'tabprevious'"
    tmux neww "nvim -c 'terminal'"
    tmux rename-window "$base"
    popd
end
