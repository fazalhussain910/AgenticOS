#!/usr/bin/env python3
"""Hybra Assistant: a small Claude-powered helper for Hybra OS.

  hybra ask "how do I free up space?"   answer in the terminal
  hybra ask --gui                       popup (Win + C)
  hybra ask --setup / --setup-gui       save your own Anthropic API key on this PC
  hybra ask --model <name>              pick the Claude model (default: claude-haiku-5-5)
  hybra ask --forget                    delete the saved key

The assistant may suggest `hybra` commands. Nothing runs without your yes,
and only safe `hybra` commands are allowed (never raw shell).
"""
import json, os, re, shlex, subprocess, sys, urllib.request, urllib.error, getpass

CFG = os.path.join(os.path.expanduser("~"), ".config", "hybra")
KEY_FILE = os.path.join(CFG, "api_key")
MODEL_FILE = os.path.join(CFG, "model")
DEFAULT_MODEL = "claude-haiku-5-5"
API = "https://api.anthropic.com/v1/messages"
TITLE = "Hybra Assistant"
ICON = "/usr/share/pixmaps/hybra-os-logo.png"

# hybra sub-commands the assistant may offer to run (after the user says yes)
ALLOWED = {
    "info", "update", "rollback", "status", "clean", "ram", "boot", "zram", "lite",
    "search", "install", "remove", "apps", "game", "mode", "shortcuts", "fix",
    "layout", "reset-desktop", "welcome", "version", "help", "dev", "drivers",
}
SAFE_ARG = re.compile(r"^[A-Za-z0-9._+@:/=-]+$")


def safe_command(line):
    """Return the argv list if `line` is an allowed hybra command, else None."""
    try:
        parts = shlex.split(line.strip())
    except ValueError:
        return None
    if len(parts) < 2 or parts[0] != "hybra" or parts[1] not in ALLOWED:
        return None
    if not all(SAFE_ARG.match(p) for p in parts[1:]):
        return None
    return parts


def read(path):
    try:
        with open(path) as f:
            return f.read().strip()
    except OSError:
        return ""


def api_key():
    return os.environ.get("ANTHROPIC_API_KEY") or read(KEY_FILE)


def save_key(key):
    key = key.strip()
    if not key:
        return False
    os.makedirs(CFG, exist_ok=True)
    fd = os.open(KEY_FILE, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    with os.fdopen(fd, "w") as f:
        f.write(key + "\n")
    return True


def hybra_help():
    try:
        out = subprocess.run(["hybra", "help"], capture_output=True, text=True, timeout=10).stdout
    except Exception:
        out = ""
    return re.sub(r"\x1b\[[0-9;]*m", "", out)


def system_prompt():
    return (
        "You are Hybra Assistant, built into Hybra OS (a Linux desktop by Fazal Hussain, "
        "based on Fedora Atomic with KDE Plasma 6; apps come from Flathub; the system "
        "updates as a whole image and can roll back). Help the user in short, plain "
        "language. Reply in the user's language; if they write Roman Urdu, reply in Roman "
        "Urdu, never in Hindi/Devanagari script.\n\n"
        "When a hybra command would do what the user wants, put each one on its own line "
        "as:  RUN: hybra <command>\n"
        "Only suggest commands from the list below. The user is asked before anything runs. "
        "For things hybra cannot do, explain the steps in words instead (System Settings, "
        "the app store, etc.). Never invent commands.\n\n" + hybra_help()
    )


def ask_claude(question):
    key = api_key()
    if not key:
        raise RuntimeError("No API key yet. Run:  hybra ask --setup")
    body = {
        "model": read(MODEL_FILE) or DEFAULT_MODEL,
        "max_tokens": 1024,
        "system": system_prompt(),
        "messages": [{"role": "user", "content": question}],
    }
    req = urllib.request.Request(
        API, data=json.dumps(body).encode(), method="POST",
        headers={"x-api-key": key, "anthropic-version": "2023-06-01",
                 "content-type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=60) as r:
            data = json.load(r)
    except urllib.error.HTTPError as e:
        detail = e.read().decode(errors="replace")[:300]
        if e.code == 401:
            raise RuntimeError("The API key was not accepted. Run:  hybra ask --setup")
        raise RuntimeError(f"Claude API error {e.code}: {detail}")
    except urllib.error.URLError as e:
        raise RuntimeError(f"No connection to Claude ({e.reason}). Check the internet.")
    return "".join(b.get("text", "") for b in data.get("content", []) if b.get("type") == "text")


def split_answer(text):
    """Separate the answer text from the suggested commands."""
    lines, cmds = [], []
    for line in text.splitlines():
        m = re.match(r"^\s*RUN:\s*(.+)$", line)
        if m:
            argv = safe_command(m.group(1).strip("` "))
            if argv and argv not in cmds:
                cmds.append(argv)
        else:
            lines.append(line)
    return "\n".join(lines).strip(), cmds


def kdialog(*args):
    return subprocess.run(["kdialog", "--title", TITLE, "--icon", ICON, *args],
                          capture_output=True, text=True)


# ---------------- terminal ----------------
def cli(question):
    try:
        text, cmds = split_answer(ask_claude(question))
    except RuntimeError as e:
        print(e, file=sys.stderr)
        return 1
    print(text)
    for argv in cmds:
        a = input(f"\nRun  {' '.join(argv)}  ? [y/N] ").strip().lower()
        if a.startswith("y"):
            subprocess.run(argv)
    return 0


def setup_cli():
    print("Paste your Anthropic API key (from console.anthropic.com). It is saved only on this PC.")
    if save_key(getpass.getpass("API key: ")):
        print(f"Saved to {KEY_FILE} (only you can read it).")
        return 0
    print("Nothing saved.")
    return 1


# ---------------- popup (Win + C) ----------------
def setup_gui():
    r = kdialog("--password", "Paste your Anthropic API key (console.anthropic.com).\n"
                              "It is saved only on this PC.")
    if r.returncode == 0 and save_key(r.stdout):
        kdialog("--msgbox", "Saved. Press Win + C any time to ask.")
        return 0
    return 1


def gui():
    if not api_key() and setup_gui() != 0:
        return 1
    r = kdialog("--inputbox", "What do you need?")
    q = r.stdout.strip()
    if r.returncode != 0 or not q:
        return 0
    try:
        text, cmds = split_answer(ask_claude(q))
    except RuntimeError as e:
        kdialog("--error", str(e))
        return 1
    if not cmds:
        kdialog("--msgbox", text or "(no answer)")
        return 0
    cmd_lines = "\n".join("  " + " ".join(a) for a in cmds)
    if kdialog("--yesno", f"{text}\n\nRun this?\n{cmd_lines}",
               "--yes-label", "Run", "--no-label", "No").returncode == 0:
        script = "; ".join(shlex.join(a) for a in cmds)
        subprocess.Popen(["konsole", "--hold", "-e", "bash", "-c", script])
    return 0


def selftest():
    good = ["hybra mode lite", "hybra install org.videolan.VLC", "hybra clean"]
    bad = ["rm -rf /", "hybra; rm -rf ~", "hybra run x.exe", "hybra mode lite && reboot",
           "sudo hybra update", "hybra install $(evil)"]
    ok = all(safe_command(c) for c in good) and not any(safe_command(c) for c in bad)
    t, c = split_answer("Sure.\nRUN: hybra mode lite\nRUN: rm -rf /\nDone")
    ok = ok and t == "Sure.\nDone" and c == [["hybra", "mode", "lite"]]
    print("selftest ok" if ok else "selftest FAILED")
    return 0 if ok else 1


def main(argv):
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__.strip())
        return 0
    a = argv[0]
    if a == "--setup":
        return setup_cli()
    if a == "--setup-gui":
        return setup_gui()
    if a == "--gui":
        return gui()
    if a == "--forget":
        if os.path.exists(KEY_FILE):
            os.remove(KEY_FILE)
        print("Key removed.")
        return 0
    if a == "--model":
        if len(argv) < 2:
            print(read(MODEL_FILE) or DEFAULT_MODEL)
            return 0
        os.makedirs(CFG, exist_ok=True)
        with open(MODEL_FILE, "w") as f:
            f.write(argv[1] + "\n")
        print(f"Model set to {argv[1]}")
        return 0
    if a == "--selftest":
        return selftest()
    return cli(" ".join(argv))


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
