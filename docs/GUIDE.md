# Hybra OS v1.0: user guide

## First login
**Hybra Welcome** opens once and asks 4 things: layout (Mac or Windows style), speed mode,
extra apps, and the Hybra Assistant. Open it again any time: app menu → *Hybra Welcome*, or `hybra welcome`.

## Keys
| Key | Does |
|---|---|
| Win | All apps (Launchpad grid) |
| Win + C | Hybra Assistant (AI) |
| Win + E / I / L / D | Files / Settings / Lock / Desktop |
| Win + Tab | All windows |
| Win + Shift + S | Screenshot of an area |
| Ctrl + Alt + T | Terminal |
| Ctrl + Shift + Esc | Task Manager |

Full list: `hybra shortcuts`.

## Speed modes
`hybra mode auto` (default) picks by RAM: under 6 GB **lite**, under 12 GB **balanced**, 16 GB+ **turbo**.
Also: `beauty` (every effect), `performance` (for games). `hybra game` = performance + Steam.

## Layout
`hybra layout mac` (top bar + dock) or `hybra layout windows` (bottom taskbar).
Panels messed up? `hybra reset-desktop`.

## Apps
- App Store (Bazaar) or `hybra install <name>`.
- Windows `.exe`: double-click (opens in Bottles) or `hybra run file.exe`.
- Games: Steam, Heroic (Epic/GOG), Prism Launcher (Minecraft Java).
  Games with kernel anti-cheat (Valorant, Fortnite, PUBG, Apex…) do not run on Linux.

## Hybra Assistant
`hybra ask --setup` once (paste your own Anthropic API key; it stays on this PC only).
Then `hybra ask "how do I free up space?"` or press **Win + C**.
It can suggest `hybra` commands; nothing runs until you say yes. `hybra ask --forget` deletes the key.

## Updates and safety
`hybra update` updates the whole system (applies on reboot). Something broke? `hybra rollback`.
