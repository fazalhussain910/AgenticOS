#!/usr/bin/env bash
# Hybra OS branding. Runs once while the image is being built.
set -oue pipefail

# Show "Hybra OS" as the system name. We keep ID/ID_LIKE untouched so
# Bazzite and Fedora tools keep working.
sed -i \
  -e 's/^NAME=.*/NAME="Hybra OS"/' \
  -e 's/^PRETTY_NAME=.*/PRETTY_NAME="Hybra OS v0.5 (based on Bazzite)"/' \
  /usr/lib/os-release

# Our own command must be executable
chmod +x /usr/bin/hybra

echo "Hybra OS branding applied"
