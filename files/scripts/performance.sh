#!/usr/bin/env bash
# Hybra OS v0.4: low-RAM defaults. Background apps that most people don't need
# are not started at login. Each one can be turned back on with `hybra lite off`.
set -oue pipefail

for f in \
  /etc/xdg/autostart/org.kde.kdeconnect.daemon.desktop \
  /etc/xdg/autostart/org.kde.discover.notifier.desktop \
  /etc/xdg/autostart/org.kde.plasma-welcome.desktop \
  /etc/xdg/autostart/geoclue-demo-agent.desktop
do
  if [ -f "$f" ]; then
    sed -i '/^Hidden=/d' "$f"
    echo "Hidden=true" >> "$f"
    echo "Hybra OS: not starting $(basename "$f") at login"
  fi
done
# Bazzite's own welcome app and announcements are not started (Hybra OS gets its own welcome app later)
rm -f /etc/skel/.config/autostart/bazzite-portal.desktop
for f in /etc/xdg/autostart/bazzite-announcement.desktop; do
  [ -f "$f" ] && { sed -i '/^Hidden=/d' "$f"; echo "Hidden=true" >> "$f"; }
done
echo "Hybra OS performance defaults applied"
