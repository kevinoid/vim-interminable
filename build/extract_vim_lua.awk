#!/usr/bin/awk -f
# Extract highlight commands from runtime/colors/vim.lua

# indent used in *.vim files
BEGIN { indent = "    " }

function die(err) {
    print "Error: " err > "/dev/stderr"
    exit 1
}

function trim(s) {
    gsub(/^[ \t]+|[ \t]+$/, "", s)
    return s
}

function join_attrs(attrs,    attr, out) {
    out = ""
    for (attr in attrs) {
        out = out (out == "" ? "" : ",") attr
    }
    return out
}

function get_line_indent(line,    lindent) {
    match(line, /^[[:space:]]*/)
    lindent = substr(line, 1, RLENGTH)
    gsub(/  /, indent, lindent)
    return lindent
}

function hi_to_highlight(line, \
        args, ct, cterm, cterms, eq, group, gui, guis, i, k, n, v) {
    if (!match(line, /hi\('[^']*',/))
        die("hi() not found")
    group = substr(line, RSTART + 4, RLENGTH - 6)
    line = substr(line, RSTART + RLENGTH)

    # work with content of table argument
    if (!match(line, /^[[:space:]]*\{/))
        die("second hi() arg is not a table")
    line = substr(line, RSTART + RLENGTH)
    if (!sub(/[[:space:]]*\}\)[[:space:]]*(--.*)?$/, "", line))
        die("hi() line doesn't end with })")

    # hi('X', {})
    if (line == "") {
        return "highlight clear " group
    }

    # hi('X', { link = 'Y' })
    if (match(line, /link = '[^']*'/)) {
        return "highlight link " group " " \
              substr(line, RSTART + 8, RLENGTH - 9)
    }

    # extract nested cterm = { ... } table
    delete cterm
    if (match(line, /cterm = \{[^}]*\}/)) {
        ct = substr(line, RSTART + 9, RLENGTH - 10)
        line = substr(line, 1, RSTART - 1) substr(line, RSTART + RLENGTH)
        n = split(ct, parts, ",")
        for (i = 1; i <= n; i++) {
            k = parts[i]
            sub(/^[[:space:]]*/, "", k)
            sub(/[[:space:]]*=.*$/, "", k)
            cterm[k] = 1
        }
    }

    # combine remaining args, placing attrs in gui
    args = ""
    delete gui
    n = split(line, parts, ",")
    for (i = 1; i <= n; i++) {
        if (match(parts[i], /^[[:space:]]*$/)) {
            # empty part introduced by cterm removal
            continue
        }

        eq = index(parts[i], "=")
        if (!eq)
            die("missing \"=\" in table member")
        k = trim(substr(parts[i], 1, eq - 1))
        v = trim(substr(parts[i], eq + 1))
        if (v == "true") {
            gui[k] = 1
        } else {
            if (k == "bg" || k == "fg" || k == "sp") {
                k = "gui" k
            }

            sub(/^'/, "", v)
            sub(/'$/, "", v)
            args = args " " k "=" v
        }
    }

    cterms = join_attrs(cterm)
    if (cterms) {
        args = args " cterm=" cterms
    }

    guis = join_attrs(gui)
    if (guis) {
        args = args " gui=" guis
    }

    return "highlight " group args
}

# convert hi() to highlight command
/^[[:space:]]*hi\(/ {
    have_hi = 1
    print get_line_indent($0) hi_to_highlight($0)
    next
}


# ignore lines before first highlight command
!have_hi { next }

# preserve comments
/^[[:space:]]*--[[:space:]]/ {
    print get_line_indent($0) "\"" substr($0, index($0, "-") + 2)
    next
}

# convert if background checks
/^[[:space:]]*if[[:space:]]+vim\.o\.background[[:space:]]*==/ {
    background = $0
    sub(/^[^']*/, "", background)
    sub(/'[^']*$/, "'", background)
    print get_line_indent($0) "if &background is# " background
    next
}
/^[[:space:]]*else[[:space:]]*(--.*)?$/ { print get_line_indent($0) "else"; next }
/^[[:space:]]*end[[:space:]]*(--.*)?$/  { print get_line_indent($0) "endif"; next }
