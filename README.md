## Table of Contents

1. [Introduction](#introduction)
2. [Roadmap](#roadmap)
3. [Build](#build)
4. [Releases](#releases)
5. [Contributors](#contributors)
6. [License](#license)
7. [Notice](#notice)
8. [Collection 1: General POSIX Shell Functions](#collection-1-general-posix-shell-functions)
9. [Collection 2: POSIX Shell Functions for Shell Option Parsing](#collection-2-posix-shell-functions-for-shell-option-parsing)

## Introduction

[`shell-glossary`](https://github.com/mscalindt/shell-glossary)
is a glossary of reusable
[POSIX](https://pubs.opengroup.org/onlinepubs/9799919799.2024edition/)
shell functions. It features collections of optimized functions for general
use; or about ~4K portable (and documented) LOC with powerful capabilities,
precisely.

```
$ bash showcase.sh "$PWD"/src
20260328
real 0.05
user 0.05
sys 0.00
4127 LOC

$ cat showcase.sh
git describe
for f in "$1"/*; do . "$f"; done
c() { c="$((${c:-0}+1))"; }
time -p { for f in "$1"/*; do for_fline -shell "$f" c; done; }
printf "%s\n" "$c LOC"
```

Currently, the state of the functions is considered unstable until certain
criteria in [Roadmap](#roadmap) are met.

## Roadmap

* Portable C89 in-house program to follow/resolve symbolic links.
* Unit tests (`wunit`).
  * Makefile to run the unit tests.
* Benchmarks in `bash`, `dash`, `ksh`.
* Shell code style guide.
  * Assert code for style.
* Assertable function documentation header syntax.
  * Assertable function documentation header.
* ~~Manpage of `shell-glossary`.~~ (Done: a9f4a36)
  * Provide manpage equivalents of the function documentation headers.
* ~~Makefile to build src/ into a `shell-glossary` file.~~ (Done: a9f4a36)

## Build

```
git clone https://github.com/mscalindt/shell-glossary
cd shell-glossary
make
```

## Releases

Source code releases follow the `YYYYMMDD` format.

To list the available releases, check out the available tags or use `git tag`.

For updates on recent changes, see the [NEWS](NEWS) file. Changes that break
backward compatibility should always be mentioned.

## Contributors

Contribution guidelines will be published in the future. At this time,
external contributions are not accepted.

For a list of people who have contributed to `shell-glossary`,
see the [CREDITS](CREDITS) file.

## License

[KEYCLA 1.0 License](LICENSE)

## Notice

This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

---

## Collection 1: General POSIX Shell Functions

A collection of reusable pure and very portable shell functions
with optional external utility calls.

- [ABSPATH()](src/abspath):
Convert a relative pathname into an absolute pathname
- [ARG_SAVE()](src/arg_save):
Save with single-quote escape an argument into a variable
- [ARG_SET()](src/arg_set):
Set with single-quote escape an argument into a variable
- [ASSERT()](src/assert):
Assert a string
- [CCOUNT()](src/ccount):
Count the times character(s) appear in a string using IFS
- [CCOUNT_POSIX()](src/ccount_posix):
Count the times a character appears in a string using PE
- [CONFIRM_CONT()](src/confirm_cont):
Assert confirmation to continue
- [COUNT_DIR()](src/count_dir):
Count visible directories in a directory
- [COUNT_DIR_DOT()](src/count_dir_dot):
Count `.*` (dot/hidden) directories in a directory
- [COUNT_FILE()](src/count_file):
Count visible file objects in a directory
- [COUNT_FILE_DOT()](src/count_file_dot):
Count `.*` (dot/hidden) file objects in a directory
- [COUNT_OBJ()](src/count_obj):
Count all visible objects in a directory
- [COUNT_OBJ_DOT()](src/count_obj_dot):
Count all `.*` (dot/hidden) objects in a directory
- [ERR()](src/err):
Print formatted text to stderr
- [ESC_SED()](src/esc_sed):
Escape a string to be used literally as a POSIX `sed` string
- [FED()](src/fed):
Create a deterministic file data edit format
- [FILE_PRELOAD()](src/file_preload):
Read a file into a variable
- [FLINE()](src/fline):
Get a specific line in a file
- [FMODE_OCTAL()](src/fmode_octal):
Convert octal to "file mode" string
- [FOR_FLINE()](src/for_fline):
Process each populated file line with a function
- [FOR_IFS()](src/for_ifs):
Process each populated IFS field split with a function
- [FOR_PCHUNK()](src/for_pchunk):
Process each cumulative path segment with a function
- [FOR_PCHUNK_FIND()](src/for_pchunk_find):
Find success among cumulative path segments using a function
- [FOR_PCHUNK_FIND_REV()](src/for_pchunk_find_rev):
Find success among cumulative path segments in reverse using a function
- [FOR_PCHUNK_REV()](src/for_pchunk_rev):
Process each cumulative path segment in reverse with a function
- [FOR_SLINE()](src/for_sline):
Process each populated string line with a function
- [FTYPE()](src/ftype):
Identify the type of an object on the filesystem
- [INFO()](src/info):
Print formatted text
- [LIBFILE()](src/libfile):
Modify regular file data in-memory using a deterministic format
- [MAP()](src/map):
Process each argument with a function
- [MAP_FIND()](src/map_find):
Find success among arguments using a function
- [MAP_FIND_REV()](src/map_find_rev):
Find success among arguments in reverse using a function
- [MAP_REV()](src/map_rev):
Process each argument in reverse with a function
- [MAP_TRY()](src/map_try):
Process each argument with a function irrespective of rc
- [MAP_TRY_REV()](src/map_try_rev):
Process each argument in reverse with a function irrespective of rc
- [MASK_CHECK()](src/mask_check):
Assert a bit, the power of 2, in a pseudo-bitmask shell variable
- [MASK_SET()](src/mask_set):
Set a bit, the power of 2, in a pseudo-bitmask shell variable
- [MASK_UNSET()](src/mask_unset):
Unset a bit, the power of 2, in a pseudo-bitmask shell variable
- [NUM_TO_CHAR()](src/num_to_char):
Create N amount of character(s) using PE
- [PATH_SPEC()](src/path_spec):
Lexically normalize a path into an assertable canonical path
- [PATH_SPEC_FS()](src/path_spec_fs):
Semantically normalize a path into an assertable canonical path
- [PATH_SPEC_STATIC()](src/path_spec_static):
Modify a path string
- [PATH_STRIP()](src/path_strip):
Strip a path N segments RTL
- [REPLCHAR()](src/replchar):
Replace specific character(s) with character(s) in a string using IFS
- [REPLCHAR_POSIX()](src/replchar_posix):
Replace a specific character with character(s) in a string using PE
- [REPLSTR_SED_POSIX()](src/replstr_sed_posix):
Replace a substring with character(s) in a string using `sed`
- [SLINE()](src/sline):
Get a specific line in a string
- [SQ_ARG()](src/sq_arg):
Get N evaluated argument in a single-quotes array of arguments
- [SQ_ARG_EXTRACT()](src/sq_arg_extract):
Extract an evaluated argument in a single-quotes array of arguments

## Collection 2: POSIX Shell Functions for Shell Option Parsing

A collection of reusable pure and very portable shell functions
to make shell option parsing a breeze.

- [OPD_MAX()](src/opd_max):
Signify operand count exceeds maximum allowed
- [OPD_MIN()](src/opd_min):
Signify operand count below minimum required
- [OPT()](src/opt):
Match a POSIX option
- [OPT_ERR()](src/opt_err):
Signify option failure
- [OPT_INVALID()](src/opt_invalid):
Signify invalid option
- [OPT_LONG()](src/opt_long):
Match a GNU/long option
