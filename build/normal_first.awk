#!/usr/bin/awk -f
# Move `highlight Normal` to the top to satisfy check_colors.vim

# print highlight Normal line
/^[[:space:]]*hi(ghlight)?!?[[:space:]]+Normal[[:space:]]/ {
    print
    next
}

# buffer all other lines
{ buf[++n] = $0 }

# print buffered lines
END {
    for (i = 1; i <= n; i++)
        print buf[i]
}
