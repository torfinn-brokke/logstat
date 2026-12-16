BEGIN {
    FS = "|"
    if (ARGC <= 1)
        error("no input files; at least one expected")
    for (i = 1; i <= ARGC-1; i++) {
        if (ARGV[i] ~ /\/$/)
            error("input file is a directory: ", ARGV[i])
        else if (getline <ARGV[i] == 0)
            error("input file is empty: ", ARGV[i])
        else if (system("test ! -e " ARGV[i] " 1>&2") == 0)
            error("input file does not exist: ", ARGV[i])
        else if (getline <ARGV[i] == -1)
            error("file is unreadable: ", ARGV[i])
    }
}

{
    count_valid++
    if ($0 ~ /^$/) { count_valid--; next }
    else if ($0 ~ /^#/) { count_valid--; next }

    if ($2 ~ /ERROR/) { err++ }
    else if ($2 ~ /WARN/) { warn++ }
    else if ($2 ~/INFO/) { info++ }
    else {info_msg("expected level INFO/WARN/ERROR: line ", NR); count_invalid++ }
}

END {
    printf("File(s) contain(s) %s errors, %s warnings and %s info messages.\n",
        err, warn, info)
    printf("Total number of valid entries: %s\n", count_valid)
    printf("Total number of invalid entries: %s\n", count_invalid)
}

function error(msg, file) {
    printf("ERROR: %s%s\n", msg, file) >"/dev/stderr"
    exit 1
}

function info_msg(msg, l) {
    printf("INFO: %s%s\n", msg, l)
}
