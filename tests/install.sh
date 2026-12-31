#!/bin/sh
# Check an install and every logo switch without touching the host theme.
set -eu
cd "$(dirname "$0")/.."
DESTDIR=$(mktemp -d)
export DESTDIR
trap 'rm -rf -- "$DESTDIR"' EXIT
theme=$DESTDIR/usr/share/plymouth/themes/segue

logos=$(./install.sh --list)
test ! -e "$theme"
./install.sh
diff -r segue "$theme"

for logo in $logos; do
    ./install.sh "$logo"
    if [ "$logo" = arch ]; then
        cmp segue/logo.png "$theme/logo.png"
    else
        cmp "logos/$logo.png" "$theme/logo.png"
    fi
done

./install.sh arch
for invalid in unknown ../segue/fill ''; do
    if ./install.sh "$invalid" 2>/dev/null; then
        echo "Unexpectedly accepted '$invalid'" >&2
        exit 1
    fi
done
diff -r segue "$theme"
