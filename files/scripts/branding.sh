#!/usr/bin/env bash
# Hybra OS branding. Runs once while the image is being built.
# ID/ID_LIKE stay as they are so the Bazzite/Fedora tools underneath keep working;
# everything a person can see says Hybra OS.
set -oue pipefail
VER="v0.6"
OSR=/usr/lib/os-release
setkey() { # key value
  if grep -q "^$1=" "$OSR"; then sed -i "s|^$1=.*|$1=\"$2\"|" "$OSR"; else echo "$1=\"$2\"" >> "$OSR"; fi
}
setkey NAME "Hybra OS"
setkey PRETTY_NAME "Hybra OS $VER"
setkey VARIANT "Hybra OS"
setkey LOGO "hybra-os-logo"
setkey ANSI_COLOR "0;38;2;61;214;245"
setkey DEFAULT_HOSTNAME "hybra"
setkey HOME_URL "https://hybraos.vercel.app"
setkey DOCUMENTATION_URL "https://github.com/fazalhussain910/HybraOS"
setkey SUPPORT_URL "https://github.com/fazalhussain910/HybraOS/issues"
setkey BUG_REPORT_URL "https://github.com/fazalhussain910/HybraOS/issues"
setkey BOOTLOADER_NAME "Hybra OS $VER"
# The boot menu takes its name from here
FEDORA=$(rpm -E %fedora)
echo "Hybra OS release $FEDORA" > /etc/system-release

gtk-update-icon-cache -f /usr/share/icons/hicolor >/dev/null 2>&1 || true

# Terminal welcome text and fastfetch logo
cp /usr/share/hybra/motd.md /usr/share/ublue-os/motd/template.md 2>/dev/null || true
cp /usr/share/hybra/motd.md /usr/share/ublue-os/motd/template.sv.md 2>/dev/null || true
cp /usr/share/hybra/logo.txt /usr/share/ublue-os/bazzite/logo.txt 2>/dev/null || true

# Steam does not start by itself at login (saves RAM); "hybra game" opens it
rm -f /etc/skel/.config/autostart/steam*.desktop

chmod +x /usr/bin/hybra
echo "Hybra OS branding applied"
