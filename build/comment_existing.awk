#!/usr/bin/awk -f
# Comment out highlight lines which exist in a reference file
# Usage: comment_existing.awk <reference_file> <input_file>

# lines in first (i.e. reference) file
NR == FNR {
    # only consider highlight commands
    if ($1 != "highlight" && \
        $1 != "hi" && \
        $1 != "highlight!" && \
        $1 != "hi!")
        next

    i = 2
    if ($i == "default") i++
    if ($i == "clear" || $i == "link") i++
    seen[$i] = 1
    next
}

/^[[:space:]]*hi(ghlight)?!?[[:space:]]/ {
    i = 2
    if ($i == "default") i++
    if ($i == "clear" || $i == "link") i++
    if ($i in seen) {
        match($0, /^[[:space:]]*/)
        print substr($0, RSTART, RLENGTH) "\"" substr($0, RSTART + RLENGTH)
    } else {
        print
    }
    next
}

# pass through everything else
{ print }
