# logstat

[![Project Status: Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active) [![License](https://img.shields.io/github/license/torfinn-brokke/logstat)](https://github.com/torfinn-brokke/logstat/blob/main/LICENSE) [![Last Commit](https://img.shields.io/github/last-commit/torfinn-brokke/logstat)](https://github.com/torfinn-brokke/logstat/commits/main)

This is an AWK program for processing the contents of log files.

> **NOTE:** this has been a learning project for me as part of getting to grips with Bash scripting, SQLite3, and using GitHub. Treat it like what it is: an experimental learning tool.

## Requirements

`logstat` requires `gawk` to be installed on your system. It is made with `gawk` version 5.2.1.

To check whether it is already installed, run the following command:

```bash
$ command -v gawk
```

If it is already installed, this command will indicate where it is installed, commonly `/usr/bin/gawk`. If the command returns nothing, you do not have `gawk` installed.

To install it on Linux, use one of the following three commands depending on which Linux distribution you are on:

```bash
$ sudo apt install gawk     # Debian-based distributions (Ubuntu, Linux Mint...)
$ sudo dnf install gawk     # Red Hat-based distributions (Fedora, RHEL...)
$ sudo pacman -S gawk       # Arch Linux
```

If you are on another Linux distribution, or using Windows/macOS, consult the relevant documentation for how to install `gawk`.

## Installation

Clone the repository:

```bash
$ git clone https://github.com/torfinn-brokke/logstat.git
```

Run the program from the directory it is in using the following command:

```bash
$ gawk -f logstat.awk file_1.log file_2.log
```

There is no limit to the amount of files that can be processed per execution of the program.

## Usage

`logstat` takes one or more files as input and generates a combined report showing the sum total of records in all files that match each of the levels `INFO`, `WARN` and `ERROR`. The program expects `|` as a field separator.

The program also shows the top three sources for each of the three levels (or as many sources as there are if there are fewer than three) by the number of times they occur in the records. In the event of a tie, the first source name in an ascending sort wins.

Legal entries that are not records (blank lines and comments prefixed by `#`) are silently ignored and not included in any totals. In this case, `logstat` exits with an exit code of 0, just like any normal run.

Bad records generate a visible and informative error message (a record error) directed to STDERR, and the final report has a reference to these errors. Record errors do not count towards any totals, and still allows the program to finish with an exit code of 0.

Input validation prevents invalid input of the following types:

* No file names.
* Wrong file paths.
* Paths that are directories.
* Unreadable files.
* Zero-byte files.

All of these will cause `logstat` to terminate with an exit code of 1, an error message to STDERR, and no report being generated.

The following types of invalid input will be excluded from the totals in the final report, result in an error message to STDERR and an entry in the report, and allow `logstat` to finish with an exit code of 0:

* An empty source.
* Too few/too many fields.
* A level that is neither `INFO`, `WARN` or `ERROR`.
* A date and time that is not in the DD.MM.YYYY HH:MM:SS format, including invalid dates and times like 30.02.2027 or 16:69:00.

## Notes

* This project has mainly served as an exercise during my journey towards mastering the AWK language.

## License

[MIT](https://choosealicense.com/licenses/mit/)
