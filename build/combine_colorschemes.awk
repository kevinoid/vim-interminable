#!/usr/bin/awk -f
# Combine colorscheme files into interminable.vim

BEGIN {
    if (!highlight_c) {
        print "Error: highlight_c must be defined by caller" >"/dev/stderr"
        exit 1
    }

    if (!syncolor_vim) {
        print "Error: syncolor_vim must be defined by caller" >"/dev/stderr"
        exit 1
    }

    if (!vim_lua) {
        print "Error: vim_lua must be defined by caller" >"/dev/stderr"
        exit 1
    }
}

/^[[:space:]]*".*[[:space:]]BEGIN[[:space:]]/ {
    if (index($0, "highlight.c")) {
        in_repl = "highlight.c"
        filename = highlight_c
    } else if (index($0, "syncolor.vim")) {
        in_repl = "syncolor.vim"
        filename = syncolor_vim
    } else if (index($0, "vim.lua")) {
        in_repl = "vim.lua"
        filename = vim_lua
    } else {
        print "Error: Unrecognized BEGIN block: " $0 >"/dev/stderr"
        exit 1
    }

    match($0, /^[[:space:]]*/)
    indent = substr($0, RSTART, RLENGTH)

    # retain BEGIN marker
    print

    # insert content from filename, indented to match BEGIN marker
    while ((rc = (getline line < filename)) > 0) {
        print indent line
    }
    if (rc < 0) {
        print "Error: Error reading from " filename > "/dev/stderr"
        exit 1
    }

    next
}

/^[[:space:]]*".*[[:space:]]END[[:space:]]/ {
    if (!in_repl || !index($0, in_repl)) {
        print "Error: END does not match " in_repl ": " $0 >"/dev/stderr"
        exit 1
    }

    in_repl = ""
}

# pass through everything else
!in_repl { print }
