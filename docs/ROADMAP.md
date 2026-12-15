# Hybra OS roadmap

Goal: one OS with Mac-level looks, Windows-style shortcuts, console-level gaming, Windows .exe support,
a great developer setup and a built-in AI agent, all light enough for an 8 GB laptop.

## Done
| Version | What shipped |
|---|---|
| v0.1 | BlueBuild recipe on Bazzite, branding, `hybra` command (info, update, rollback, status, clean), signing |
| v0.2 | macOS-style look: WhiteSur dark theme, top bar with global menu, floating centred dock, wallpaper |
| v0.3 | Windows shortcuts (Win+E, Win+D, Win+L, Win+I, Win+R, Win+Tab, Win+↑/↓, Win+Shift+S, Ctrl+Shift+Esc, Ctrl+Alt+T…), `hybra mode beauty/balanced/performance`, `hybra shortcuts`, `hybra fix`, apps commands |
| v0.4 | Low RAM: zram = RAM size (zstd), memory sysctls, Baloo off, background extras off, `hybra lite on/off`, `hybra boot`, `hybra zram zstd/lz4` |
| v0.5 | Gaming (`hybra game`), .exe → Bottles (`hybra run`), VS Code + Node.js + GitHub CLI, `hybra dev setup` (Claude Code), apps installed on first boot, installer ISO (archive.org + GitHub Releases) |
| rename | Agentic OS → **Hybra OS**, new Hybrid Helix logo and wallpaper (2026-12-15) |
| v0.6 | Hybra everywhere (os-release, boot menu name, About, icons, terminal banner, fastfetch logo), Bazzite Portal/announcements off, Steam no longer autostarts, **adaptive modes** (`hybra mode auto`: lite <6 GB, balanced <12 GB, turbo 16 GB+), installer RAM check 3.5 GB with Continue anyway. Target: smooth interface on 4 GB |
| v0.7 | Hybra wallpaper on the login and lock screens, Hybra login splash (logo on dark), `hybra reset-desktop` (puts back top bar, dock, Launchpad), Prism Launcher (Minecraft Java) on first boot, automatic image tests after every build |
| v0.8 | **Hybra Welcome** on first login (layout Mac/Windows, speed mode, extra apps, assistant setup; reopen from the app menu or `hybra welcome`), Windows-style layout (`hybra layout windows`) |
| v0.9 | **Hybra Assistant**: `hybra ask "…"` in the terminal and a Win + C popup. Uses the user's own Anthropic API key (saved only on the PC, `hybra ask --setup`). Suggests `hybra` commands and runs them only after a yes; raw shell commands are never run |

## Now: testing (needs Fazal)
- [ ] Boot the ISO in VirtualBox, then on the EliteBook.
- [ ] Check: wallpaper, top bar, dock, `hybra help`, shortcuts, `.exe` double-click, first-boot apps.
- [ ] Measure idle RAM and compare zstd vs lz4 while gaming (pick the default).
- [ ] Note every bug with a screenshot → fix → new image.

## Next
| Version | Plan |
|---|---|
| v0.6 | **Hybra Assistant** (Win+C): a Claude-powered agent panel that can answer, open apps, change settings and run `hybra` commands with confirmation. `hybra ask "…"` in the terminal. |
| v0.7 | Welcome app on first boot: pick look (Mac / Windows layout), pick mode, sign in to Claude, install extra apps |
| v0.8 | Polish: Hybra icon theme accents, boot splash (Plymouth) with the logo, login screen theme, sounds |
| v0.9 | Website (3D, Night & Day design) + public beta |
| v1.0 | Stable release, tested on several laptops |
