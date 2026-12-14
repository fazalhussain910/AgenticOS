#!/usr/bin/env bash
# Agentic OS v0.4: low-RAM defaults. Background apps that most people don't need
# are not started at login. Each one can be turned back on with `aos lite off`.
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
    echo "Agentic OS: not starting $(basename "$f") at login"
  fi
done
echo "Agentic OS performance defaults applied"
