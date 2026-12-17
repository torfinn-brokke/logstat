@load "filefuncs"

BEGIN {
    FS = "|"
    err = 0
    warn = 0
    info = 0
    count_valid = 0
    count_invalid = 0
    if (ARGC <= 1)
        error("no input files; at least one expected")
    for (i = 1; i <= ARGC-1; i++) {
        if (ARGV[i] ~ /\/$/)
            error_fatal("input file is a directory: ", ARGV[i])
        else if (getline <ARGV[i] == 0)
            error_fatal("input file is empty: ", ARGV[i])
        else if (stat(ARGV[i], null) == -1)
            error_fatal("input file does not exist: ", ARGV[i])
        else if (getline <ARGV[i] == -1)
            error_fatal("file is unreadable: ", ARGV[i])
    }
}

{
    if (fatalerror != 1) {
        count_valid++
        if ($0 ~ /^$/) {
            count_valid--
            next
        } else if ($0 ~ /^#/) {
            count_valid--
            next
        } else if (NF != 4) {
            error_nonfatal("incorrect number of records; expected 4: line ", NR)
            next
        } else if (time_val($1) == 1) {
            error_nonfatal("invalid date/time: line ", NR)
            next
        } else {
            if ($2 ~ /ERROR/) {
                err++
                errtype[$3]++
                print $3, err, errtype[$3]
            } else if ($2 ~ /WARN/) {
                warn++
                warntype[$3]++
            } else if ($2 ~/INFO/) {
                info++
                infotype[$3]++
            } else {
                error_nonfatal("expected level INFO/WARN/ERROR: line ", NR)
            }
        }
    }
}

END {
    if (fatalerror != 1) {
        printf("\n--- START REPORT ---\n\n")
        printf("File(s) contain(s) %s errors, %s warnings and %s info messages.\n",
            err, warn, info)
        printf("Total number of valid entries: %s\n", count_valid)
        printf("Total number of invalid entries: %s\n", count_invalid)
        printf("\n--- END REPORT ---\n")
    }
}

function error_fatal(msg, file) {
    printf("ERROR: %s%s\n", msg, file) >"/dev/stderr"
    fatalerror = 1
    exit 1
}

function error_nonfatal(msg, l) {
    printf("ERROR: %s%s\n", msg, l) >"/dev/stderr"
    count_valid--
    count_invalid++
}

function time_val(t,    x, y, z, w, time_err) {
    gsub(/\.|:/, " ", t)
    split(t, x, " ")
    y = x[3] " " x[2] " " x[1] " " x[4] " " x[5] " " x[6]
    z = mktime(y)
    w = strftime("%Y %m %d %H %M %S", z)
    if (y !~ w)
        time_err = 1
    return time_err
}

function isort(A, n,    i, j, t) {
    for (i = 2; i <= n; i++) {
        for (j = i; j > 1 && A[j-1] > A[j]; j--) {
            t = A[j-1]; A[j-1] = A[j]; A[j] = t
        }
    }
}
