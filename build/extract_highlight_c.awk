#!/usr/bin/awk -f
# Extract highlight commands from src/highlight.c.

# indent used in *.vim files
BEGIN { indent = "    " }

# highlight init command array declaration
/char \*\(highlight_init_(both|light|dark)\[\]\)/ {
    in_init = 1

    # put light/dark commands in an if/else block
    match($0, /highlight_init_(both|light|dark)/)
    init_bg = substr($0, RSTART + 15, RLENGTH - 15)
    if (init_bg == "light") {
        prefix = indent
        print "if &background is# 'light'"
    } else if (init_bg == "dark") {
        prefix = indent
        print "else"
    } else {
        prefix = ""
    }
    next
}

# end of initializer
in_init && /^};/ { in_init = 0; next }

# close if/else block for light/dark commands
END { print "endif" }

# skip everything outside of initializers
!in_init { next }

# convert `#ifdef` to `if has()`
/^[ \t]*#ifdef[ \t]*FEAT_/ {
    match($0, /FEAT_([[:graph:]]*)/)
    feat = substr($0, RSTART + 5, RLENGTH - 5)
    if (feat == "GUI_MSWIN") {
	feat = "gui_win32"
    } else {
        feat = tolower(feat)
    }

    print prefix "if has('" feat "')"
    prefix = prefix indent
    next
}
/^[ \t]*#endif/ {
    prefix = substr(prefix, 1, length(prefix) - length(indent))
    print prefix "endif"
    next
}

{
    line = $0
    # look for string and comment tokens
    while (match(line, /"([^"\\]|\\.)*"|\/\//)) {
        tok = substr(line, RSTART, RLENGTH)
        pre = substr(line, 1, RSTART - 1)
        line = substr(line, RSTART + RLENGTH)

        if (tok == "//")                # rest of line is a comment
            break

        if (pre ~ /CENT[ \t]*\([ \t]*$/)
            continue                    # first CENT() argument: not used

        print prefix "highlight " substr(tok, 2, length(tok) - 2)
    }
}
