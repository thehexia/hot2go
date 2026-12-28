#!/usr/bin/env bash
# Installs or updates the limit-break skills for Codex under their plain names, such as $lb3.
# Codex puts the plugin's name in front of any skill inside a plugin folder, so this copies them out of it.
#
# Usage: ./install-codex.sh [folder]     (default: ~/.agents/skills)
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
dest=${1:-$HOME/.agents/skills}
# Marks the folders this script made. It never replaces or removes a folder without it.
marker=.limit-break-version

case $dest in
  -h | --help) sed -n '2,5s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit 0 ;;
  -*) echo "Unknown option: $dest" >&2; exit 2 ;;
esac

version=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$root/.codex-plugin/plugin.json")
[ -n "$version" ] || { echo "No version found in $root/.codex-plugin/plugin.json" >&2; exit 1; }

conflicts=
for source in "$root"/skills/*/; do
  target=$dest/$(basename "$source")
  if [ -L "$target" ] || { [ -e "$target" ] && [ ! -f "$target/$marker" ]; }; then
    conflicts="$conflicts  $target"$'\n'
  fi
done
if [ -n "$conflicts" ]; then
  printf 'Nothing was installed. These already exist and did not come from this script:\n%s' "$conflicts" >&2
  echo "Move or rename them, then run this again." >&2
  exit 1
fi

mkdir -p "$dest"
staging=$(mktemp -d "$dest/.limit-break-XXXXXX")
trap 'rm -rf "$staging"' EXIT
cp -R "$root/skills/." "$staging/"

for source in "$staging"/*/; do
  name=$(basename "$source")
  echo "$version" > "$staging/$name/$marker"
  rm -rf "${dest:?}/$name"
  mv "$staging/$name" "$dest/$name"
done

# Remove skills that an earlier version installed and this one no longer has.
for old in "$dest"/*/"$marker"; do
  [ -f "$old" ] || continue
  name=$(basename "$(dirname "$old")")
  if [ ! -d "$root/skills/$name" ] && [ ! -L "$dest/$name" ]; then
    rm -rf "${dest:?}/$name"
    echo "Removed $name, which is no longer part of limit-break."
  fi
done

echo "Installed limit-break $version in $dest. Start a new Codex session, then type \$lb3."
if grep -qs 'plugins\."limit-break@' "${CODEX_HOME:-$HOME/.codex}/config.toml"; then
  echo "The limit-break plugin is installed too, so each skill shows up twice. To remove it: codex plugin remove limit-break@hot2go"
fi
