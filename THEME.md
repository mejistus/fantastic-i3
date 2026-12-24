# Themes: macOS Tahoe, dark everywhere (as of 2026-09-24)

The goal: one dark Tahoe look for GTK 2/3/4, Qt 5/6, fcitx5 and rofi on i3/X11.

## Where things come from (this repo has only the settings, no binaries)

| Part | Upstream | Package |
|---|---|---|
| GTK theme | vinceliuice/MacTahoe-gtk-theme | AUR `mactahoe-gtk-theme` (only the `-Dark-solid` variant) |
| Kvantum theme | vinceliuice/MacTahoe-kde `Kvantum/` | AUR `mactahoe-plasma-theme-git` (a copy is in `Kvantum/MacTahoe/`) |
| Icons / cursors | vinceliuice/MacTahoe-icon-theme | AUR `mactahoe-icon-theme-git` (installed but not in use, see below) |
| fcitx5 base theme | `/usr/share/fcitx5/themes/wechat-dark` | comes with fcitx5 |
| rofi theme | lr-tech/rofi-themes-collection (spotlight-dark, font changed to Inter) | edited by hand |

## Made here

- `fcitx5/themes/wechat-dark-menu/`: the panel of wechat-dark unchanged, with six places in `[Menu*]` made dark (background `#2d2d2d`, highlight in WeChat green `#07c160`). The original menu highlights white text on white, which is unreadable.

## Where the files go

```
Kvantum/kvantum.kvconfig            → ~/.config/Kvantum/kvantum.kvconfig
Kvantum/MacTahoe/                   → ~/.config/Kvantum/Themes/MacTahoe/
qt5ct/qt5ct.conf                    → ~/.config/qt5ct/qt5ct.conf
qt6ct/qt6ct.conf                    → ~/.config/qt6ct/qt6ct.conf
rofi/themes/spotlight-dark.rasi     → ~/.config/rofi/themes/spotlight-dark.rasi
gtk-3.0/settings.ini                → ~/.config/gtk-3.0/settings.ini
gtk-4.0/settings.ini                → ~/.config/gtk-4.0/settings.ini
gtk-2.0/gtkrc-2.0                   → ~/.gtkrc-2.0
xsettingsd/xsettingsd.conf          → ~/.config/xsettingsd/xsettingsd.conf
fcitx5/conf/classicui.conf          → ~/.config/fcitx5/conf/classicui.conf
fcitx5/themes/wechat-dark-menu/     → ~/.local/share/fcitx5/themes/wechat-dark-menu/
kde/kdeglobals ([Icons] Theme)      → ~/.config/kdeglobals (KDE apps take their icons from here, or fall back to breeze)
fontconfig/fonts.conf               → ~/.config/fontconfig/fonts.conf (monospace = Maple)
kitty/kitty.conf                    → ~/.config/kitty/kitty.conf (font Maple Mono)
```

## System files (not in this repo's reach, need sudo)

```bash
# Qt uses qt6ct (/etc/environment)
QT_QPA_PLATFORMTHEME=qt6ct
# GTK for root (timeshift and others): MacTahoe-Dark-solid in /root/.config/gtk-{3,4}.0/settings.ini too
# Three-finger gestures on the Magic Trackpad (settings in touchegg/, linked from ~/.config/touchegg; i3/start.sh starts the client)
sudo pacman -S --needed touchegg && sudo systemctl enable --now touchegg.service
# Touchpad speed (pointer 0.4, scrolling 12, faster than the default): copy the X settings and log in again
sudo cp ~/Documents/fantastic-i3/xorg/30-touchpad.conf /etc/X11/xorg.conf.d/
```

## Reloading

Without logging out:

```bash
pkill -HUP xsettingsd          # XSETTINGS (always after nwg-look, which otherwise only writes the file)
fcitx5-remote -r               # the input method theme; a different theme name needs a restart of fcitx5
i3-msg reload                  # i3
# Qt apps read new settings when they start; /etc/environment needs a new login
```

## Known problems

1. `MacTahoe-Dark` (without solid) does not exist on disk. GTK falls back to the light Adwaita with it, so use `MacTahoe-Dark-solid`.
2. Kvantum 1.x has no Qt 5 backend, so old Qt 5 apps fall back to Fusion. There is no fix (`kvantum-qt5-git` is unmaintained).
3. nwg-look overwrites `~/.gtkrc-2.0`, as its header says: after Apply, edit it again.
4. Icons (`breeze`) and cursors (`breeze_cursors`) are not switched to Tahoe yet, although the package is installed. It needs a new login.
5. This repo is public: never commit keys or tokens, for example in `ZSHRC`.

## Fixed along the way

- xsettingsd kept announcing the old settings over the new theme (`pkill -HUP xsettingsd` after changes).
- GTK pointed to `MacTahoe-Dark`, which does not exist, and fell back to the light Adwaita (now `MacTahoe-Dark-solid`).
- KDE apps ignored the icons of qt6ct because of kdeglobals.
- The custom palette of qt6ct covered the dark colours of Kvantum.
- Apps with Qt linked statically (WeChat) cannot be themed.
- The menu of fcitx5's wechat-dark was unreadable, hence `wechat-dark-menu`.
