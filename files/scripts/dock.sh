#!/usr/bin/env bash
# Build Crystal Dock (GPL-3.0, https://github.com/dangvd/crystal-dock): a dock with
# smooth macOS-style "wave" zoom that works on KDE Plasma 6 (Wayland).
set -euo pipefail
COMMIT=14e7d88589d8ab73f3d3984fe2ad0a2e96c07904   # pinned, Apr 2026
BUILD_DEPS="cmake gcc-c++ qt6-qtbase-private-devel wayland-devel layer-shell-qt-devel"

rpm -qa --qf '%{NAME}\n' | sort > /tmp/before.txt
dnf5 install -y $BUILD_DEPS

mkdir -p /tmp/crystal-dock && cd /tmp/crystal-dock
git init -q && git remote add origin https://github.com/dangvd/crystal-dock
git fetch -q --depth 1 origin "$COMMIT" && git checkout -q FETCH_HEAD
# Hybra patch: tell KWin where each dock icon is, so the genie (Magic Lamp) flies into it
git apply /usr/share/hybra/crystal-dock-genie.patch
cmake -S src -B build -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release
cmake --build build --parallel
cmake --install build
test -x /usr/bin/crystal-dock

# Remove only the build tools we added (runtime Qt/Wayland libs are part of the base image)
rpm -qa --qf '%{NAME}\n' | sort > /tmp/after.txt
NEW=$(comm -13 /tmp/before.txt /tmp/after.txt | tr '\n' ' ')
[ -n "$NEW" ] && dnf5 remove -y $NEW || true
ldd /usr/bin/crystal-dock | grep -q "not found" && { echo "crystal-dock lost a library"; exit 1; }
rm -rf /tmp/crystal-dock /tmp/before.txt /tmp/after.txt
echo "Crystal Dock built (wave dock)"
