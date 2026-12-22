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
        in_repl = 1
        last_begin = "highlight.c"
        filename = highlight_c
    } else if (index($0, "syncolor.vim")) {
        in_repl = 1
        last_begin = "syncolor.vim"
        filename = syncolor_vim
    } else if (index($0, "termdebug.vim")) {
        # TODO: Write extractor script
        last_begin = "termdebug.vim"
        print
        next
    } else if (index($0, "vim.lua")) {
        in_repl = 1
        last_begin = "vim.lua"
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
    if (!last_begin || !index($0, last_begin)) {
        print "Error: END does not match " last_begin ": " $0 >"/dev/stderr"
        exit 1
    }

    in_repl = 0
    last_begin = ""
}

# pass through everything else
!in_repl { print }
