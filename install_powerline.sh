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

# Install Powerline for VIM.
# Ubuntu packages Powerline itself (python3-powerline), so we install it with
# apt instead of `pip3 install --user`: since Ubuntu 23.04 pip refuses to
# touch the system Python (PEP 668 "externally-managed-environment") unless
# you pass --break-system-packages, and every Ubuntu release bumps the Python
# minor version (3.14 on 26.10), which would orphan a --user install. The apt
# package installs the vim bindings into /usr/lib/python3/dist-packages,
# which configs/.vimrc picks up.
sudo apt-get update
sudo apt-get install -y vim python3-powerline fonts-powerline

# Copy into the invoking user's home directory (no sudo: that would create
# root-owned dotfiles under $HOME that the user can no longer edit/delete).
cp configs/.vimrc ~/.vimrc

# Install the patched Powerline font. Delegates to fonts/install.sh, which
# installs to the XDG-standard ~/.local/share/fonts on Linux.
script_dir="$(cd "$(dirname "$0")" && pwd)"
"$script_dir/fonts/install.sh"
