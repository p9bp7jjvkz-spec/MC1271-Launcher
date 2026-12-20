#!/usr/bin/env sh
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
configuration=${1:-Release}
case "$configuration" in Release|Debug) ;; *) echo "Usage: sh build.sh [Release|Debug]" >&2; exit 2 ;; esac
sh "$root/setup.sh"
src="$root/work/MC1271-Launcher-2.3.61-Source"
sdk="$src/.tools/dotnet/dotnet"
if [ ! -x "$sdk" ] || ! "$sdk" --list-sdks | grep -Eq '^10\.0\.[0-9]+ '; then
    sdk=$(command -v dotnet)
fi
"$sdk" --list-sdks | grep -Eq '^10\.0\.[0-9]+ ' || { echo '.NET 10 SDK not found after setup.' >&2; exit 1; }
"$sdk" build "$src/portable/launcher-portable/MC1271.Portable.csproj" -c "$configuration" --no-restore --nologo
