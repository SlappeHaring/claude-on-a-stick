#!/usr/bin/env bash
# One-time setup: run this FROM the stick on your own Linux machine (e.g. Kali).
set -e
STICK="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
echo "Stick folder: $STICK"

# 1. Can we write to the stick?
if ! touch "$STICK/.write-test" 2>/dev/null; then
  echo "Can't write to the stick as $(whoami). Remount it with your user:"
  echo "  sudo umount \"$(findmnt -no TARGET -T "$STICK")\""
  echo "  sudo mkdir -p /mnt/stick && sudo mount -o uid=\$(id -u),gid=\$(id -g) /dev/disk/by-label/<YOUR_LABEL> /mnt/stick"
  exit 1
fi
rm -f "$STICK/.write-test"

# 2. Get the Linux binary via the official installer, then copy the real file to the stick.
case "$(uname -m)" in x86_64) ARCH=x64 ;; aarch64|arm64) ARCH=arm64 ;; *) echo "Unsupported CPU"; exit 1 ;; esac
if [ ! -e "$HOME/.local/bin/claude" ]; then
  echo "Installing Claude Code on this machine to grab the binary..."
  curl -fsSL https://claude.ai/install.sh | bash
fi
mkdir -p "$STICK/bin" "$STICK/claude-config"
cp "$(readlink -f "$HOME/.local/bin/claude")" "$STICK/bin/claude-linux-$ARCH"
echo "Copied binary -> bin/claude-linux-$ARCH ($("$STICK/bin/claude-linux-$ARCH" --version 2>/dev/null || echo '?'))"

# 3. Settings on the stick: no auto-updates (the updater would install onto the host).
if [ ! -f "$STICK/claude-config/settings.json" ]; then
  printf '{\n  "env": {\n    "DISABLE_AUTOUPDATER": "1"\n  }\n}\n' > "$STICK/claude-config/settings.json"
fi

chmod +x "$STICK/claude.sh" 2>/dev/null || true
echo
echo "Done. Now start it once and log in:"
echo "  bash \"$STICK/claude.sh\""
echo "Then type /login if it asks. The login is saved on the stick (claude-config/)."
