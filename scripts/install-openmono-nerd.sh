#!/bin/sh
set -eu

[ "$(uname -s)" = Darwin ] || exit 0

version=1.001
release="OpenMonoNerd-$version"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://github.com/anomalyco/openmono/releases/download/v$version/$release.zip" -o "$tmp/font.zip"
unzip -q "$tmp/font.zip" "$release/ttf/*.ttf" -d "$tmp"
mkdir -p "$HOME/Library/Fonts"
cp "$tmp/$release/ttf/"*.ttf "$HOME/Library/Fonts/"
printf 'Installed OpenMono Nerd %s in %s\n' "$version" "$HOME/Library/Fonts"
