BEGIN {
    FS = "|"
    if (ARGC <= 1) {
        print "ERROR: no input files; at least one expected" >"/dev/stderr"
        exit 1 
    }
    for (i = 1; i <= ARGC-1; i++)
        if (ARGV[i] ~ /\/$/) {
            printf("ERROR: input file %s is a directory\n", ARGV[i]) >"/dev/stderr"
            exit 1
        } else if (getline <ARGV[i] == 0) {
            printf("ERROR: input file %s is empty\n", ARGV[i]) >"/dev/stderr"
            exit 1
        } else if (system(test ! -f ARGV[i])) {
            printf("ERROR: input file %s does not exist\n", ARGV[i]) >"/dev/stderr"
            exit 1
        } else if (getline <ARGV[i] == -1) {
            printf("ERROR: file %s is unreadable\n", ARGV[i]) >"/dev/null"
            exit 1
        }
}
