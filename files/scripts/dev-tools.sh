#!/usr/bin/env bash
# Agentic OS v0.5: Visual Studio Code (same method Bazzite DX uses).
set -oue pipefail
dnf5 config-manager addrepo --from-repofile="https://packages.microsoft.com/yumrepos/vscode/config.repo"
dnf5 config-manager setopt vscode-yum.enabled=0
dnf5 install --enable-repo="vscode-yum" -y code
echo "Agentic OS dev tools installed"
