# scripts
## Description
This repository contains Bash scripts I use on my local network, along with support files, code snippets, templates, and other documentation.

## License
Copyright © 2025, Richard B. Romig

Programs in this repository are licensed under the GNU General Public Licencse, version 2 which can be found in the [repository](https://github.com/RickRomig/scripts/blob/main/LICENSE).

## Function Library
The `functionlib.bash` script is a collection of commonly used functions and global variables that I use in many of my scripts. To use it, simply source it near the beginning of the script, before variable declarations, functions, or any executed code.

Ideally, `functionlib.bash` should be located in `~/bin` or a directory linked to `~/bin`.

### Shellcheck
If you use ShellCheck to check syntax, include ShellCheck directives to tell Shellcheck the location of the script and to disable associated error messages. Place the following Shellcheck directies directly beneath the header information:
```bash
## Shellcheck Directives ##
# shellcheck source=/home/<user>/bin/files/functionlib.bash
# shellcheck disable=SC1091
source ~/bin/files/functionlib.bash || { printf "\e[91mERROR:\e[0m Unable to source functionlib.bash\n"; exit 1; }
```
* Disabling SC1091 is not required if using `shellcheck -x` to check syntax or if `external-sources=true` is set in `~/.config/shellcheckrc`.
* In the ShellCheck source directive, the full path to the sourced file must be given becaause ShellCheck is not able to include sourced files from paths that are determined at runtime.
* If sourcing from outside the `~/bin` directory, change the path in the directive or configuration file. Use the full path, i.e., `/home/username/script-directory`.

### Sourcing the function library
Source `functionlib.bash` before any any other code. Edit the path if running it from a directory other than `~/bin`.
```bash
## Source function library ##
# shellcheck source=/home/<user>/bin/files/functionlib.bash
source ~/bin/files/functionlib.bash || { printf "\e[91mERROR:\e[0m Unable to source functionlib.bash\n"; exit 1; }
```

## Directories
### cronjobs
Contains scripts that are run as user or system cron jobs.

### docs
Supporting markdown documentation for functions contained in `functionlib.bash`, `~/.bashrc`, and `~/.bash_aliases`. The directory also contains examples of commonly used routines in my scripts that are not in functions.

### files
Contains support files called by scripts. These files include the function library (functionlib.bash), sed scripts, audio files, preference files, and files to be appended or prepended to other files.

### snippets
Contains markdown files of code snippets and code examples.

### Templates
Contains templates for shell scripts, C/C++ source code, configuration files, and open-source licenses.

## Terms and conditions
These programs are free software; you can redistribute them and/or modify them under the terms of the GNU General Public License as published by the Free Software Foundation; either version 2 of the License, or (at your option) any later version.

These programs are distributed in the hope that they will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

#### Rick Romig (*The Luddite Geek*)
##### 27 December 2026
