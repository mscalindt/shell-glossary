set -e

NAME="$1"

shift

FILE=
for _arg in "$@"; do
    FILE="$FILE
$(cat "$_arg")"
done

printf "%s\n" "$FILE" > "$NAME"
printf "%s\n" "> $PWD/$NAME"
