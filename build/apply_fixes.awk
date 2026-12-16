#!/usr/bin/awk -f
# Apply fixes to highlight commands

# Add nocombine to TabLine and TabLineSel as in
# https://github.com/neovim/neovim/commit/3f25e81c5bc82fe5eaed3b597a1bc647e50ea5a4
# to work around changes in
# https://github.com/neovim/neovim/pull/29976
/^[[:space:]]*highlight[[:space:]]*TabLine(Sel)?[[:space:]]/ {
    if (index($0, "nocombine")) {
        print "Error: nocombine already in " $0 "!?" > "/dev/stderr"
        exit 1
    }

    line = $0
    if (!match(line, /cterm=[[:graph:]]*/)) {
        print "Error: No cterm= in " $0 "!?" > "/dev/stderr"
        exit 1
    }
    line = substr(line, 1, RSTART + RLENGTH - 1) \
         ",nocombine" \
         substr(line, RSTART + RLENGTH)

    if (!match(line, /gui=[[:graph:]]*/)) {
        print "Error: No gui= in " $0 "!?" > "/dev/stderr"
        exit 1
    }
    line = substr(line, 1, RSTART + RLENGTH - 1) \
         ",nocombine" \
         substr(line, RSTART + RLENGTH)

    print line
    next
}

# pass through everything else
{ print }
