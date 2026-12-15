# Hybra OS downloads (for the website)

Latest ISO: **Hybra OS v1.0** (release candidate), built 2026-12-15, 64-bit (x86_64), ~7.6 GB.

| What | Link |
|---|---|
| GitHub (4 parts + join script) | https://github.com/fazalhussain910/HybraOS/releases/tag/iso-20261215-1302 |
| Direct single ISO (archive.org, always the newest) | https://archive.org/download/hybra-os/hybra-os-live-amd64.iso |

SHA256 of `hybra-os-live-amd64.iso`:
```
7c158f33cf03315b0741e705a6fb4ef1b04b96533d5191e1807636881c44f94c
```

Join the parts on Windows: put all `.part` files + `join-on-windows.bat` in one folder, double-click the .bat.
Check on Windows: `certutil -hashfile hybra-os-live-amd64.iso SHA256`

Note: the archive.org link switches to v1.0 once its upload finishes (until then it still serves v0.6 —
check the hash). Old "Agentic OS" ISOs (2026-12-14) are outdated: do not link them.
