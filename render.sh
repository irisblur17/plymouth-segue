#!/bin/sh
# Render the PNGs shipped with the theme. Requires librsvg and Inter.
set -eu
cd "$(dirname "$0")"
if [ "$(fc-match -f '%{family}' Inter)" != "Inter" ]; then
    echo "Install Inter before rendering the password hint." >&2
    exit 1
fi
for source in artwork/*.svg; do
    rsvg-convert --output "segue/$(basename "$source" .svg).png" "$source"
done
for source in artwork/logos/*.svg; do
    rsvg-convert --output "logos/$(basename "$source" .svg).png" "$source"
done
