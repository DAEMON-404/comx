#!/usr/bin/env bash
# install.sh — put comx, zbook and comx-cheat on your PATH.
#
#   ./install.sh                 install into ~/.local/bin (no root needed)
#   PREFIX=/usr/local ./install.sh   system-wide (run with sudo)
#   ./install.sh --uninstall     remove what this script installed
#   ./install.sh --default       also make comx the default app for .cbz/.cbr
set -euo pipefail

cd -- "$(dirname -- "$0")"

PREFIX="${PREFIX:-$HOME/.local}"
BIN="$PREFIX/bin"
APPS="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
[[ "$PREFIX" != "$HOME/.local" ]] && APPS="$PREFIX/share/applications"
TOOLS=(comx zbook comx-cheat)
MIMES=(application/x-cbz application/x-cbr application/x-cb7
       application/vnd.comicbook+zip application/vnd.comicbook-rar)

say()  { printf '\033[38;2;196;167;231m❀\033[0m %s\n' "$*"; }
warn() { printf '\033[38;2;246;193;119m!\033[0m %s\n' "$*"; }

if [[ "${1:-}" == "--uninstall" ]]; then
  for t in "${TOOLS[@]}"; do rm -f "$BIN/$t"; done
  rm -f "$BIN"/__pycache__/zbook*.pyc   # comx imports zbook, Python caches it
  rmdir "$BIN/__pycache__" 2>/dev/null || true
  rm -f "$APPS/comx.desktop"
  say "removed ${TOOLS[*]} from $BIN"
  say "your saved places are still in ~/.local/state/comx (delete by hand if you want)"
  exit 0
fi

mkdir -p "$BIN" "$APPS"
for t in "${TOOLS[@]}"; do
  install -m 755 "$t" "$BIN/$t"
done
install -m 644 comx.desktop "$APPS/comx.desktop"
command -v update-desktop-database >/dev/null && update-desktop-database "$APPS" 2>/dev/null || true
say "installed ${TOOLS[*]} into $BIN"

if [[ "${1:-}" == "--default" ]]; then
  for m in "${MIMES[@]}"; do xdg-mime default comx.desktop "$m"; done
  say "comx is now the default for comic archives"
fi

# ── dependency check: report, never install ──
missing=()
python3 -c 'import PyQt6' 2>/dev/null || missing+=("PyQt6")
python3 -c 'import PIL'   2>/dev/null || missing+=("Pillow")
python3 -c 'import numpy' 2>/dev/null || missing+=("numpy")
command -v bsdtar >/dev/null || command -v 7z >/dev/null || missing+=("bsdtar or 7z")
if ((${#missing[@]})); then
  warn "missing: ${missing[*]}  (see the README for the install line for your distro)"
fi

case ":$PATH:" in
  *":$BIN:"*) ;;
  *) warn "$BIN is not on your PATH — add it to your shell rc:  export PATH=\"$BIN:\$PATH\"" ;;
esac
