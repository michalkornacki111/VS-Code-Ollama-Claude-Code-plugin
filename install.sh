#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VSIX="$SCRIPT_DIR/ollama-claude-launcher-3.1.2.vsix"

if [[ ! -f "$VSIX" ]]; then
  echo "Error: Could not find $VSIX" >&2
  exit 1
fi

CODE_BIN=""
if command -v code >/dev/null 2>&1; then
  CODE_BIN="code"
elif command -v code-insiders >/dev/null 2>&1; then
  CODE_BIN="code-insiders"
elif [[ -x "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" ]]; then
  CODE_BIN="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
elif command -v flatpak >/dev/null 2>&1 && flatpak info com.visualstudio.code >/dev/null 2>&1; then
  echo "Installing Ollama Claude Launcher into Flatpak VS Code..."
  flatpak run com.visualstudio.code --install-extension "$VSIX" --force
  echo "Done! Reload VS Code (Ctrl+Shift+P -> Developer: Reload Window)."
  exit 0
else
  echo "Error: VS Code CLI ('code') was not found on PATH." >&2
  echo "You can still install manually in VS Code:" >&2
  echo "  Extensions (Ctrl+Shift+X / Cmd+Shift+X) -> '...' -> Install from VSIX..." >&2
  echo "  Select: $VSIX" >&2
  exit 1
fi

echo "Installing Ollama Claude Launcher using '$CODE_BIN'..."
"$CODE_BIN" --install-extension "$VSIX" --force
echo "Done! Reload VS Code (Ctrl+Shift+P / Cmd+Shift+P -> Developer: Reload Window)."
