#!/bin/sh
set -eu
src="$(cd "$(dirname "$0")/.." && pwd)/mecbook.koplugin"
root="${KINDLE_ROOT:-/run/media/${USER:-$(id -un)}/Kindle}"
dest="$root/koreader/plugins/mecbook.koplugin"
[ -d "$root/koreader/plugins" ] || { echo "Kindle not mounted at $root (set KINDLE_ROOT)" >&2; exit 1; }
rm -rf "$dest"
cp -r "$src" "$dest"
rm -f "$dest/mecbook_tokens.lua.sample"
echo "Deployed to $dest"
