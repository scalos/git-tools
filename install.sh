#!/usr/bin/env bash
set -e
src="$(cd "$(dirname "$0")" && pwd)/bin"
mkdir -p "$HOME/.local/bin"
for f in "$src"/*; do
  ln -sf "$f" "$HOME/.local/bin/$(basename "$f")"
  echo "linked $(basename "$f")"
done
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) echo "⚠ Add this to your shell config: export PATH=\"\$HOME/.local/bin:\$PATH\"" ;;
esac