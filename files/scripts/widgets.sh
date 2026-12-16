#!/usr/bin/env bash
# macOS-style widgets from the community (both GPL-3.0), built in at pinned commits:
#  - Liquid Glass KDE Widgets (Jack Faith, https://github.com/jaxparrow07/liquidglass-kde-widgets):
#    desktop clock, weather, music
#  - KDE Control Station (Eliver Lara, https://github.com/EliverLara/kde-control-station):
#    the Control Center in the top bar
#  - Tahoe Launcher (Eliver Lara, https://github.com/EliverLara/TahoeLauncher): the Win-key app launcher
set -euo pipefail
LG_COMMIT=3d8e15cefabce15b8fe9d2799e79c33e91b5a5bd
KCS_COMMIT=bb473188a19d6cbe89a9c1bb5b08c7ddc609375d
TAHOE_COMMIT=cd16bce908083318066b4463a15cf6a17ee316cb
DEST=/usr/share/plasma/plasmoids
mkdir -p "$DEST"

fetch() { # repo commit dir
  mkdir -p "$3" && cd "$3"
  git init -q && git remote add origin "https://github.com/$1"
  git fetch -q --depth 1 origin "$2" && git checkout -q FETCH_HEAD
  cd - >/dev/null
}
plasmoid_id() { python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["KPlugin"]["Id"])' "$1"; }

# ---- Liquid Glass widgets ----
fetch jaxparrow07/liquidglass-kde-widgets "$LG_COMMIT" /tmp/lg
git -C /tmp/lg apply /usr/share/hybra/liquidglass-weather-autolocate.patch
for p in clock-digital weather music; do
  id=$(plasmoid_id "/tmp/lg/packages/$p/metadata.json")
  mkdir -p "$DEST/$id"
  tar -C "/tmp/lg/packages/$p" -chf - . | tar -C "$DEST/$id" -xf -   # -h: copy the shared files, not links
  cp /tmp/lg/LICENSE "$DEST/$id/LICENSE"
done
# The upstream widgets bundle Apple's SF Pro fonts, which may not be redistributed.
# Swap every non-free font file for Inter (SIL Open Font License); Barlow (OFL) stays.
INTER=$(fc-match -f '%{file}' 'Inter:style=Regular')
[ -f "$INTER" ] || { echo "Inter font not found"; exit 1; }
find "$DEST"/com.jaxparrow07.macoswidgets.* -type f \( -name '*.otf' -o -name '*.ttf' \) ! -iname 'barlow*' \
  -exec cp "$INTER" {} \;

# ---- KDE Control Station ----
fetch EliverLara/kde-control-station "$KCS_COMMIT" /tmp/kcs
id=$(plasmoid_id /tmp/kcs/package/metadata.json)
mkdir -p "$DEST/$id"
cp -r /tmp/kcs/package/. "$DEST/$id/"
cp /tmp/kcs/LICENSE "$DEST/$id/LICENSE"

# ---- Tahoe Launcher ----
fetch EliverLara/TahoeLauncher "$TAHOE_COMMIT" /tmp/tahoe
id=$(plasmoid_id /tmp/tahoe/metadata.json)
mkdir -p "$DEST/$id"
cp -r /tmp/tahoe/metadata.json /tmp/tahoe/contents /tmp/tahoe/LICENSE "$DEST/$id/"

rm -rf /tmp/lg /tmp/kcs /tmp/tahoe
echo "Hybra widgets installed: $(ls "$DEST" | grep -c -e macoswidgets -e KdeControlStation -e TahoeLauncher)"
