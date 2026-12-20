#!/usr/bin/env sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$root"
if command -v sha256sum >/dev/null 2>&1; then sha256sum -c SHA256SUMS.txt; else shasum -a 256 -c SHA256SUMS.txt; fi
src="$root/work/MC1271-Launcher-2.3.61-Source"
if [ ! -d "$src" ]; then
    mkdir -p "$root/work"
    stage=$(mktemp -d "$root/work/.stage.XXXXXXXX")
    unzip -q MC1271-Launcher-2.3.61-Source.zip -d "$stage"
    [ ! -e "$src" ] || { echo "$src already exists." >&2; exit 1; }
    mv "$stage/MC1271-Launcher-2.3.61-Source" "$src"
    rmdir "$stage"
fi
sh "$src/tools/prepare-portable.sh"
