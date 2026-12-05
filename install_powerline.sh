#!/usr/bin/env bash

# Fail on any command.
set -euo pipefail

# Run as yourself, not via sudo/root: `~` below must resolve to your real
# home directory. The apt-get calls already use sudo internally where
# needed and will prompt for your password when they do.
if [ "$(id -u)" -eq 0 ]; then
	echo "error: do not run this script with sudo/as root." >&2
	echo "       run it as yourself, e.g.: ./install_powerline.sh" >&2
	exit 1
fi

# fonts-powerline provides the PowerlineSymbols fallback font, which is what
# renders the zsh theme's arrows and Git branch glyphs in Ptyxis with the
# system monospace font.
sudo apt-get update
sudo apt-get install -y fonts-powerline

# Install the patched Powerline font. Delegates to fonts/install.sh, which
# installs to the XDG-standard ~/.local/share/fonts on Linux.
script_dir="$(cd "$(dirname "$0")" && pwd)"
"$script_dir/fonts/install.sh"
