#!/usr/bin/awk -f
# Copy cterm highlight arguments to gui arguments, replacing any existing gui
# arguments

BEGIN {
    # The same color names are handled differently for cterm and gui:
    # cterm names are mapped to indexes by
    # https://github.com/vim/vim/blob/v9.2.1501/src/highlight.c#L679-L709
    # https://github.com/neovim/neovim/blob/v0.12.6/src/nvim/highlight_group.c#L825-L872
    # indexes may be mapped to colors differently by different terminals:
    # https://github.com/GNOME/vte/blob/e32dba1d5cf884959af5b2c0691db00c263ea048/src/sixel-context.cc#L224
    # gui names are mapped to colors using X11's rgb.txt
    # https://github.com/vim/vim/blob/v9.2.1501/src/highlight.c#L2712-L2717
    # https://github.com/vim/vim/blob/v9.2.1501/runtime/colors/lists/default.vim
    # https://github.com/neovim/neovim/blob/v0.12.6/src/nvim/highlight_group.c#L2426-L3138
    #
    # Map color names to how they appear in libvte (e.g. GNOME & XFCE Terminal)
    color_map["black"] = "#000000"
    color_map["blue"] = "#5555ff"
    color_map["brown"] = "#aa5500"
    color_map["cyan"] = "#55ffff"
    color_map["darkblue"] = "#0000aa"
    color_map["darkcyan"] = "#00aaaa"
    color_map["darkgray"] = "#6c6c6c"
    color_map["darkgreen"] = "#00aa00"
    color_map["darkgrey"] = "#6c6c6c"
    color_map["darkmagenta"] = "#aa00aa"
    color_map["darkred"] = "#aa0000"
    color_map["gray"] = "#a8a8a8"
    color_map["green"] = "#55ff55"
    color_map["grey"] = "#a8a8a8"
    color_map["lightblue"] = "#5fd7ff"
    color_map["lightcyan"] = "#afffff"
    color_map["lightgray"] = "#aaaaaa"
    color_map["lightgreen"] = "#87ffaf"
    color_map["lightgrey"] = "#aaaaaa"
    color_map["lightmagenta"] = "#ffd7ff"
    color_map["lightred"] = "#ffd7d7"
    color_map["lightyellow"] = "#ffffaf"
    color_map["magenta"] = "#ff55ff"
    color_map["red"] = "#ff5555"
    color_map["white"] = "#ffffff"
    color_map["yellow"] = "#ffff55"

    # Map color numbers as well
    color_map[0] = color_map["black"]
    color_map[1] = color_map["darkred"]
    color_map[2] = color_map["darkgreen"]
    color_map[3] = color_map["brown"]
    color_map[4] = color_map["darkblue"]
    color_map[5] = color_map["darkmagenta"]
    color_map[6] = color_map["darkcyan"]
    color_map[7] = color_map["lightgray"]
    color_map[8] = color_map["darkgray"]
    color_map[9] = color_map["red"]
    color_map[10] = color_map["green"]
    color_map[11] = color_map["yellow"]
    color_map[12] = color_map["blue"]
    color_map[13] = color_map["magenta"]
    color_map[14] = color_map["cyan"]
    color_map[15] = color_map["white"]
}

function cterm_to_gui(key, val) {
    sub(/^cterm/, "gui", key)
    if (key != "gui" && val != "NONE") {
        if (tolower(val) in color_map) {
            val = color_map[tolower(val)]
        } else {
            printf "Error: no color mapping for '%s' (line %d)\n", val, NR \
                > "/dev/stderr"
            exit 1
        }
    }
    return key "=" val
}

# highlight command with key=arg arguments
/^[[:space:]]*hi(ghlight)?!?[[:space:]]+.+=/ {
    cmd = $0

    # strip existing gui arguments
    gsub(/[[:space:]]+gui[^[:space:]]*=[^[:space:]]*/, "", cmd)

    # create gui equivalents for each cterm argument
    newcmd = ""
    have_cterm = 0
    while (match(cmd, /cterm(fg|bg)?=[^[:space:]]*/)) {
        have_cterm = 1
        keyarg = substr(cmd, RSTART, RLENGTH)
        eq = index(keyarg, "=")
        newcmd = newcmd \
               substr(cmd, 1, RSTART - 1) \
               keyarg " " \
               cterm_to_gui(substr(keyarg, 1, eq - 1), substr(keyarg, eq + 1))
        cmd = substr(cmd, RSTART + RLENGTH)
    }
    newcmd = newcmd cmd

    if (!have_cterm) {
        # highlight commands without cterm are preserved:
        # - Cursor/lCursor are only applied in gui mode.
        #   A highlight is necessary for visibility.
        # - TitleBar/TitleBarNC only apply in gvim GUI.
        # - Normal gui=NONE why?  Seems harmless.
        print
    } else {
        print newcmd
    }

    next
}

# pass through everything else
{ print }
