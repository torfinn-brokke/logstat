# logstat

[![Project Status: Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active) [![License](https://img.shields.io/github/license/torfinn-brokke/logstat)](https://github.com/torfinn-brokke/logstat/blob/main/LICENSE) [![Last Commit](https://img.shields.io/github/last-commit/torfinn-brokke/logstat)](https://github.com/torfinn-brokke/logstat/commits/main)

This is an AWK program for processing the contents of log files.

> **NOTE:** this has been a learning project for me as part of getting to grips with Bash scripting, SQLite3, and using GitHub. Treat it like what it is: an experimental learning tool.

## Requirements

`logstat` requires `gawk` to be installed on your system.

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

Run the program using the following command:

```bash
$ gawk -f logstat.awk file_1.log file_2.log
```

## Usage

---PENDING---

## Notes

* This project has mainly served as an exercise during my journey towards mastering the AWK language.

## License

[MIT](https://choosealicense.com/licenses/mit/)
