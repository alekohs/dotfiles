function _jj_pick_revision
    set -l selection (command jj log --no-graph --color always -r 'ancestors(@, 50) | mutable()' -T 'change_id.shortest(8) ++ " " ++ description.first_line() ++ " " ++ bookmarks ++ "\n"' 2>/dev/null \
        | fzf --ansi +m --height 60% --layout=reverse --prompt 'Revision> ' \
            --preview 'jj show --tool difft-inline --color always -r {1}' --preview-window 'right,60%')

    if test -n "$selection"
        commandline -i (string split -f1 ' ' $selection)
    end
    commandline -f repaint
end
