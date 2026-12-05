# Paco Terminal Profile

![terminal](./terminal_screenshot.png)

Zsh + Oh My Zsh with an Agnoster-based theme, the Pixegami color palette and a themed fastfetch, made
for Ubuntu's default terminal app ([Ptyxis](https://gitlab.gnome.org/chergert/ptyxis)) on the
current stable Ubuntu release, **Ubuntu 26.10**. GNOME Terminal is also configured if it's installed.

Based on the original idea and theme by Pixegami:
[pixegami/terminal-profile](https://github.com/pixegami/terminal-profile).

## Prerequisites

```bash
sudo apt-get install -y git
git clone https://github.com/Pacolias/terminal-profile.git
cd terminal-profile
```

## Installation

Run the three scripts in this order, from the repo folder, in a terminal opened inside your desktop
session. Run them as yourself, **not** with `sudo`: they ask for your password when they need it.

```bash
./install_powerline.sh
./install_terminal.sh
./install_profile.sh
```

1. **`install_powerline.sh`**: installs the Powerline fonts and symbols (RobotoMono for Powerline
   into `~/.local/share/fonts`) and the Powerline statusline for Vim (`~/.vimrc`).
2. **`install_terminal.sh`**: installs zsh and Oh My Zsh.
3. **`install_profile.sh`**:
   - installs the `zsh-autosuggestions` and `zsh-syntax-highlighting` plugins
   - copies `.zshrc` and the `pixegami-agnoster` theme
   - applies the Pixegami color palette to Ptyxis (or GNOME Terminal)
   - installs fastfetch with its config (`~/.config/fastfetch/config.jsonc`)
   - sets zsh as your default shell

Then log out and back in so every terminal opens with zsh. Run `fastfetch` to get the screenshot above.

## Undo

```bash
chsh -s /bin/bash
gsettings reset "org.gnome.Ptyxis.Profile:/org/gnome/Ptyxis/Profiles/$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d "'")/" palette
```
