#!/usr/bin/env bash
# Portable Claude Code launcher (Linux). Lives in the root of the stick.
set -e
STICK="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

case "$(uname -m)" in
  x86_64)        ARCH=x64 ;;
  aarch64|arm64) ARCH=arm64 ;;
  *) echo "Unsupported CPU: $(uname -m)"; exit 1 ;;
esac
SRC="$STICK/bin/claude-linux-$ARCH"
[ -f "$SRC" ] || { echo "Missing $SRC - run setup-stick.sh on a $ARCH Linux machine first."; exit 1; }

# Copy the binary to a local temp dir: avoids noexec / NTFS permission problems on some hosts.
RUN="${XDG_RUNTIME_DIR:-/tmp}/claude-stick-$(id -u)"
mkdir -p "$RUN" && chmod 700 "$RUN"
if ! cmp -s "$SRC" "$RUN/claude" 2>/dev/null; then
  cp "$SRC" "$RUN/claude"
  chmod +x "$RUN/claude"
fi

# Settings, history and login all live on the stick.
export CLAUDE_CONFIG_DIR="$STICK/claude-config"
export DISABLE_AUTOUPDATER=1
# Optional: a long-lived token from `claude setup-token`, saved in token.txt
if [ -s "$STICK/token.txt" ]; then
  export CLAUDE_CODE_OAUTH_TOKEN="$(tr -d '[:space:]' < "$STICK/token.txt")"
fi

exec "$RUN/claude" "$@"
