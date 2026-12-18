#!/usr/bin/awk -f
# Extract highlight commands from runtime/syntax/syncolor.vim

# indent used in *.vim files
BEGIN { indent = "    " }

function die(err) {
    print "Error: " err > "/dev/stderr"
    exit 1
}

function convert_indent(line,    lindent) {
    match(line, /^[[:space:]]*/)
    lindent = substr(line, RSTART, RLENGTH)
    gsub(/  /, indent, lindent)
    return lindent substr(line, RSTART + RLENGTH)
}

/^[[:space:]]*Syn/ {
    if ($1 == "SynLink") {
        sub(/SynLink/, "highlight link")
    } else if ($1 == "SynColor") {
        sub(/SynColor/, "highlight")
    } else {
        die("Unrecognized Syn command: " $1)
    }

    # replace tabs with a single space to match other files
    gsub(/\t+/, " ")

    print convert_indent($0)
    next
}

/^[[:space:]]*if[[:space:]]+&background[[:space:]]+/ {
    in_if_bg = 1
    # use is# instead of ==
    sub(/ == /, " is# ")
    # use ' instead of "
    gsub(/"/, "'")
    print
    next
}
in_if_bg && /^[[:space:]]*else[[:space:]]*/ {
    print
    next
}
in_if_bg && /^[[:space:]]*endif[[:space:]]*/ {
    in_if_bg = 0
    print
    next
}
