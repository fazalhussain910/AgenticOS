#!/usr/bin/env bash
# Agentic OS v0.2 — macOS-style look (WhiteSur by vinceliuice, GPLv3).
# Runs during the image build. Commits are pinned so builds are repeatable.
set -oue pipefail

WORK=$(mktemp -d)
fetch() { # repo commit dir
  git init -q "$WORK/$3"
  git -C "$WORK/$3" fetch -q --depth 1 "https://github.com/vinceliuice/$1.git" "$2"
  git -C "$WORK/$3" checkout -q FETCH_HEAD
}
fetch WhiteSur-kde        cf4df59ce91004f7ea39358b1b8ff917d5c329f7 kde
fetch WhiteSur-icon-theme 73d8040da51a9ed74e47c7366e7e9ff437601a5c icons
fetch WhiteSur-cursors    e190baf618ed95ee217d2fd45589bd309b37672b cursors

# Plasma theme, colours, window decorations, Kvantum (installs to /usr/share as root)
(cd "$WORK/kde" && HOME=/tmp ./install.sh -c dark)
# Icons (-p: KDE logo instead of the Apple logo)
(cd "$WORK/icons" && ./install.sh -p)
# Cursors
(cd "$WORK/cursors" && ./install.sh)

rm -rf "$WORK"
echo "Agentic OS desktop theme installed"
