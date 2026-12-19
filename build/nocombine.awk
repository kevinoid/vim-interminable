#!/usr/bin/awk -f
# Avoid combining highlight commands with previous (default) commands:
# - Force :highlight-link commands without default
# - Add nocombine to highlight command attrs
# - Set unset highlight args to NONE

function die(err) {
    print "Error: " err > "/dev/stderr"
    exit 1
}

function nocombine(attrs) {
    if (attrs == "NONE") return attrs
    return index(attrs, "nocombine") ? attrs : attrs ",nocombine"
}

function highlight_nocombine(line,

        arg,
        args,
        blend,
        cterm,
        ctermbg,
        ctermfg,
        ctermfont,
        ctermul,
        end,
        eq,
        font,
        gui,
        guibg,
        guifg,
        guisp,
        i,
        k,
        n,
        prefix,
        start,
        term,
        v) {
    if (!match(line, /^[[:space:]]*hi(ghlight)?!?[[:space:]]+[[:graph:]]+[[:space:]]+/)) {
        die("Unexpected highlight command format: " line)
    }

    prefix = substr(line, RSTART, RLENGTH)
    n = split(substr(line, RSTART + RLENGTH), args)
    for (i = 1; i <= n; i++) {
        arg = args[i]
        if (!(eq = index(arg, "="))) {
            die("highlight arg without \"=\": " arg)
        }

        k = substr(arg, 1, eq - 1)
        v = substr(arg, eq + 1)
        if (k == "term") term = v
        else if (k == "cterm") cterm = v
        else if (k == "ctermbg") ctermbg = v
        else if (k == "ctermfg") ctermfg = v
        else if (k == "ctermfont") ctermfont = v
        else if (k == "ctermul") ctermul = v
        else if (k == "gui") gui = v
        else if (k == "guibg") guibg = v
        else if (k == "guifg") guifg = v
        else if (k == "guisp") guisp = v
        else if (k == "font") font = v
        else if (k == "start") start = v
        else if (k == "end") end = v
        else if (k == "blend") blend = v
        else die("unrecognized highlight argument: " k)
    }

    # font, start, end, ctermfont, and ctermul do not appear in default colors:
    # https://github.com/vim/vim/blob/master/src/highlight.c
    # https://github.com/neovim/neovim/blob/master/src/nvim/highlight_group.c
    # blend appears in Neovim, but is rare and need not be overridden.
    # set term for Vim, but not Neovim, preserve for both
    return prefix \
        ((term || !is_nvim) ? "term=" (term ? term : "NONE") : "") \
        " cterm=" (cterm ? nocombine(cterm) : "NONE") \
        " ctermbg=" (ctermbg ? ctermbg : "NONE") \
        " ctermfg=" (ctermfg ? ctermfg : "NONE") \
        " gui=" (gui ? nocombine(gui) : "NONE") \
        " guibg=" (guibg ? guibg : "NONE") \
        " guifg=" (guifg ? guifg : "NONE") \
        " guisp=" (guisp ? guisp : "NONE") \
        (font ? " font=" font : "" ) \
        (start ? " start=" start : "") \
        (end ? " end=" end : "" ) \
        (ctermfont ? " ctermfont=" ctermfont : "") \
        (ctermul ? " ctermul=" ctermul : "") \
        (blend ? " blend=" blend : "")
}

# highlight command
/^[[:space:]]*hi(ghlight)?!?[[:space:]]+/ {
    # preserve :highlight-clear as-is
    if ($2 == "clear") {
        print
        next
    }

    # remove default
    if ($2 == "default") {
        sub(/default[[:space:]]+/, "")
    }

    # convert :highlight link to :highlight! link
    if ($2 == "link") {
        match($0, /^[[:space:]]*hi(ghlight)?/)
        if (substr($0, RSTART + RLENGTH, 1) != "!") {
            print substr($0, RSTART, RLENGTH) "!" substr($0, RSTART + RLENGTH)
        } else {
            print
        }

        next
    }

    # preserve :highlight {group-name} NONE
    if (toupper($3) == "NONE") {
        print
        next
    }

    print highlight_nocombine($0)
    next
}

# pass through everything else
{ print }
