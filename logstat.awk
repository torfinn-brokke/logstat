@load "filefuncs"

BEGIN {
    PROCINFO["sorted_in"] = "comp"
    FS = "|"
    err = 0
    warn = 0
    info = 0
    count_valid = 0
    count_invalid = 0
    if (ARGC <= 1)
        error_fatal("no input files; at least one expected")
    for (i = 1; i <= ARGC-1; i++) {
        if (ARGV[i] ~ /\/$/) {
            error_fatal("input file is a directory: ", ARGV[i])
            close(ARGV[i])
        } else if (getline <ARGV[i] == 0)
            error_fatal("input file is an empty (zero-byte) file: ", ARGV[i])
        else if (stat(ARGV[i], null) == -1)
            error_fatal("input file does not exist: ", ARGV[i])
        else if (getline <ARGV[i] == -1) {
            error_fatal("file is unreadable: ", ARGV[i])
            close(ARGV[i])
        }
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
            error_nonfatal("incorrect number of fields; expected 4: line ", NR)
            next
        } else if (time_val($1) == 1) {
            error_nonfatal("invalid date/time: line ", NR)
            next
        } else {
            if ($2 == "ERROR") {
                err++
                err_count[$2, " ", $3]++
            } else if ($2 == "WARN") {
                warn++
                warn_count[$2, " ", $3]++
            } else if ($2 == "INFO") {
                info++
                info_count[$2, " ", $3]++
            } else {
                error_nonfatal("expected level INFO/WARN/ERROR: line ", NR)
            }
        }
    }
}

END {
    output_err = 0
    output_warn = 0
    output_info = 0
    if (fatalerror != 1) {
        printf("\n--- START REPORT ---\n\n")
        printf("File(s) contain(s) %s errors, %s warnings and %s info messages.\n",
            err, warn, info)
        printf("\nThe three (or as many as present) error sources occurring most often are:\n\n")
        for (i in err_count) {
            print i ": " err_count[i]
            if (++output_err>= 3)
                break
            }
        printf("\nThe three (or as many as present) warning sources occurring most often are:\n\n")
        for (i in warn_count) {
            print i ": " warn_count[i]
            if (++output_warn >= 3)
                break
            }
        printf("\nThe three (or as many as present) informational sources occurring most often are:\n\n")
        for (i in info_count) {
            print i ": " info_count[i]
            if (++output_info >= 3)
                break
            }
        printf("\nTotal number of valid entries: %s\n", count_valid)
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

function comp(i1, v1, i2, v2) {
    if (v1 != v2) return (v2 - v1)
    return (i1 > i2) - (i1 < i2)
}
