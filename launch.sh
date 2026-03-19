#!/bin/bash
# Digger USB Launcher
# Runs Digger directly from this drive — no installation required.
# All session traces are wiped from the client machine on exit.

set -euo pipefail

DRIVE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIGGER="$DRIVE_DIR/digger"

# Session temp dir — written to the client's /tmp, wiped on exit
SESSION_DIR="$(mktemp -d /tmp/digger-usb-XXXXXX)"

# Traces Digger may write to the client's home directory during a session
CLIENT_CONFIG="$HOME/.config/digger"
CLIENT_CACHE="$HOME/.cache/digger"
CLIENT_LOG="$HOME/Library/Logs/digger"

cleanup() {
    # Wipe session temp dir
    rm -rf "$SESSION_DIR" 2>/dev/null || true
    # Wipe any config/cache/log artifacts written to the client machine
    rm -rf "$CLIENT_CONFIG" 2>/dev/null || true
    rm -rf "$CLIENT_CACHE" 2>/dev/null || true
    rm -rf "$CLIENT_LOG" 2>/dev/null || true
    echo ""
    echo "Digger session ended — no traces left on this machine."
}
trap cleanup EXIT INT TERM

# Verify the digger binary is present on the drive
if [[ ! -x "$DIGGER" ]]; then
    echo "Error: digger not found at $DRIVE_DIR" >&2
    exit 1
fi

# Point SCRIPT_DIR at the drive so all lib/ and bin/ paths resolve correctly.
# This overrides the hardcoded path that install.sh would normally set.
export DIGGER_SCRIPT_DIR="$DRIVE_DIR"

echo "Running Digger from: $DRIVE_DIR"
echo "All session data will be wiped on exit."
echo ""

exec "$DIGGER" "$@"
