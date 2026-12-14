# Agentic OS

**The best of every OS. The problems of none.**

Agentic OS is a custom Linux OS by **Fazal Hussain**: Mac-level design, Windows shortcuts,
gaming and Windows apps, developer tools, and a built-in AI agent. It is built with
[BlueBuild](https://blue-build.org) on top of [Bazzite](https://bazzite.gg) (Fedora Atomic).

> Status: **v0.4, early development.** Branding, the macOS-style look (WhiteSur dark theme by
> vinceliuice, a top bar, a floating dock and the Agentic OS wallpaper), Windows-style shortcuts,
> a bigger `aos` command and low-RAM defaults (zram as big as RAM, file indexer and background
> extras off, `aos lite on|off`) are in. Gaming tools, .exe support, dev tools and the ISO are next.
> Run `aos shortcuts` to see every shortcut.

## Try it (on an existing Bazzite install)

1. Switch to the unsigned image first (this installs the signing keys):
   ```
   sudo bootc switch ghcr.io/fazalhussain910/agentic-os:latest
   systemctl reboot
   ```
2. Then switch to the signed image:
   ```
   sudo bootc switch --enforce-container-sigpolicy ghcr.io/fazalhussain910/agentic-os:latest
   systemctl reboot
   ```
3. Type `aos` in a terminal.

Going back is always possible: `sudo bootc rollback`, or pick the previous entry in the boot menu.

## How this repo works

| Path | What it is |
|---|---|
| `recipes/recipe.yml` | The recipe: base image + everything we add |
| `files/system/` | Files copied into the OS as-is (`/usr/bin/aos`, wallpaper, logo) |
| `files/scripts/branding.sh` | Runs during the build (OS name, permissions) |
| `.github/workflows/build.yml` | GitHub builds a new image on every push and every day |
| `cosign.pub` | Public key to verify the images (the private key is a GitHub secret) |

## Verification

```
cosign verify --key cosign.pub ghcr.io/fazalhussain910/agentic-os
```
