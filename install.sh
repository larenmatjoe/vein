#!/usr/bin/env bash
# Build Vein and put it in ~/.local/bin, or in another folder: ./install.sh FOLDER
set -euo pipefail
to="$(realpath -m "${1:-$HOME/.local/bin}")"
cd "$(dirname "$0")"
./dev blood build vein.main -o build/vein
install -Dm755 build/vein "$to/vein"
echo "Installed $to/vein"
case ":$PATH:" in
  *":$to:"*) ;;
  *) echo "Add $to to your PATH to start it by typing: vein" ;;
esac
