#!/bin/bash
# Installs what the themes of fantastic-i3 need
# Run: bash ~/Documents/fantastic-i3/install.sh (uses yay throughout, which asks for the sudo password)
# Then copy the files and reload as described in THEME.md
set -u
cd "$(dirname "$0")"

echo "=== [1/2] AUR packages (Tahoe themes, Maple, WeChat input method skin) ==="
AUR_PKGS="mactahoe-gtk-theme mactahoe-icon-theme-git mactahoe-cursor-theme-git mactahoe-plasma-theme-git maplemono-nf-cn otf-apple-pingfang fcitx5-theme-wechat"
# shellcheck disable=SC2086
yay -S --needed --noconfirm $AUR_PKGS

echo "=== [2/2] Repository packages (Qt, input method, bar, notifications, fonts, keyring) ==="
REPO_PKGS="kvantum qt5ct qt6ct fcitx5 fcitx5-qt fcitx5-gtk fcitx5-configtool fcitx5-chinese-addons rofi kitty polybar xsettingsd clipit nwg-look dunst gnome-keyring inter-font noto-fonts noto-fonts-cjk ttf-dejavu"
# shellcheck disable=SC2086
yay -S --needed --noconfirm $REPO_PKGS

echo "=== DONE ==="
echo "Next: copy the files to your home directory (\"Where the files go\" in THEME.md), then reload (\"Reloading\")."
echo "Note: QT_QPA_PLATFORMTHEME in /etc/environment and the GTK settings of root need sudo, see THEME.md."
