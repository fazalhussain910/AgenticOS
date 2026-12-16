#!/usr/bin/env bash
# Hybra OS polish: friendly app names, Hybra boot splash.
set -oue pipefail

# Friendly app names (people should see "Files", not the Linux project names)
rename_app() { # desktop-file new-name
  local f=/usr/share/applications/$1
  [ -f "$f" ] || return 0
  sed -i -e '/^Name\[/d' -e "0,/^Name=.*/s//Name=$2/" "$f"
}
rename_app org.kde.dolphin.desktop "Files"
rename_app org.kde.konsole.desktop "Terminal"
rename_app systemsettings.desktop "Settings"
rename_app io.github.kolunmi.Bazaar.desktop "App Store"
rename_app org.kde.discover.desktop "App Store"
rename_app org.kde.plasma-systemmonitor.desktop "Task Manager"
rename_app org.kde.spectacle.desktop "Screenshot"
rename_app org.kde.kwrite.desktop "Text Editor"
rename_app org.kde.kate.desktop "Code Editor"
rename_app org.kde.ark.desktop "Archive Utility"
rename_app org.kde.kinfocenter.desktop "System Information"
rename_app code.desktop "VS Code"

# Hide developer/debug tools and leftover base-image (Bazzite) entries from the app menu
hide_app() { local f=/usr/share/applications/$1; [ -f "$f" ] && { sed -i '/^NoDisplay=/d' "$f"; sed -i '0,/^\[Desktop Entry\]/s//[Desktop Entry]\nNoDisplay=true/' "$f"; }; return 0; }
hide_app org.kde.kdebugsettings.desktop
for f in /usr/share/applications/*.desktop; do
  grep -q '^Name=.*Bazzite' "$f" && hide_app "$(basename "$f")"
done

# Boot splash: Hybra logo, then rebuild the initramfs so it shows at boot
if [ -d /usr/share/plymouth/themes/spinner ]; then
  cp /usr/share/hybra/boot-watermark.png /usr/share/plymouth/themes/spinner/watermark.png
  KVER=$(ls /usr/lib/modules | head -1)
  OSR=/usr/lib/os-release; TMP=$(mktemp); cp "$OSR" "$TMP"
  sed -Ei -e '/^((OSTREE_)?(IMAGE_)?VERSION|PRETTY_NAME|BUILD_ID|BOOTLOADER_NAME|IMAGE_ID)=/d' "$OSR"
  DRACUT_NO_XATTR=1 /usr/bin/dracut --no-hostonly --kver "$KVER" --reproducible --add fido2 \
    -f "/usr/lib/modules/$KVER/initramfs.img"
  cp "$TMP" "$OSR"; rm "$TMP"
  chmod 0600 "/usr/lib/modules/$KVER/initramfs.img"
fi
echo "Hybra OS polish applied"
