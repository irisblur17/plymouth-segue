#!/bin/sh
# Copy one ready-to-use theme. Activation and initramfs updates are separate.
set -eu
cd "$(dirname "$0")"

list_logos() {
    echo arch
    for image in logos/*.png; do
        name=${image##*/}
        echo "${name%.png}"
    done
}

if [ "$#" -gt 1 ]; then
    echo "Usage: $0 [--list | LOGO]" >&2
    exit 2
fi

logo=${1-arch}
case "$logo" in
    --list) list_logos; exit 0 ;;
    arch) mark=segue/logo.png ;;
    ''|*[!a-z0-9]*) mark= ;;
    *) mark="logos/$logo.png" ;;
esac
if [ ! -f "$mark" ]; then
    echo "Unknown logo: $logo. Run $0 --list to see the available names." >&2
    exit 2
fi

dest=${DESTDIR:-}/usr/share/plymouth/themes/segue
install -d -m 0755 "$dest"
for file in segue/*.png segue/segue.plymouth segue/segue.script; do
    name=${file##*/}
    if [ "$name" = logo.png ]; then file=$mark; fi
    install -m 0644 "$file" "$dest/$name"
done
