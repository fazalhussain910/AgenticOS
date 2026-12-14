#!/usr/bin/env bash
# Agentic OS branding. Runs once while the image is being built.
set -oue pipefail

# Show "Agentic OS" as the system name. We keep ID/ID_LIKE untouched so
# Bazzite and Fedora tools keep working.
sed -i \
  -e 's/^NAME=.*/NAME="Agentic OS"/' \
  -e 's/^PRETTY_NAME=.*/PRETTY_NAME="Agentic OS v0.3 (based on Bazzite)"/' \
  /usr/lib/os-release

# Our own command must be executable
chmod +x /usr/bin/aos

echo "Agentic OS branding applied"
