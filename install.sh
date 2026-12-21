#!/usr/bin/env bash

set -e

root=$(realpath $(dirname $0))

sudo pacman -Sy --needed --noconfirm - < $root/packages.txt

mkdir -pv ~/.config/{nvim,gtk-{3,4}.0}
mkdir -pv ~/{down,pics/{screenshots,bg},vids,dev,music}

wget https://zth.sh/bg.tar.gz
tar -xzf bg.tar.gz -C ~/pics/bg
rm bg.tar.gz

firefox --headless -CreateProfile "dots $HOME/.config/mozilla/firefox/dots"
timeout 1 firefox --headless -P dots --screenshot /dev/null || :

ln -sfTv $root/config/firefox/user.js ~/.config/mozilla/firefox/dots/user.js
ln -sfTv $root/config/firefox/chrome  ~/.config/mozilla/firefox/dots/chrome
ln -sfTv $root/config/foot            ~/.config/foot
ln -sfTv $root/config/gtk.ini         ~/.config/gtk-3.0/settings.ini
ln -sfTv $root/config/gtk.ini         ~/.config/gtk-4.0/settings.ini
ln -sfTv $root/config/hypr            ~/.config/hypr
ln -sfTv $root/config/mako            ~/.config/mako
ln -sfTv $root/config/tmux            ~/.config/tmux
ln -sfTv $root/config/nvim/init.lua   ~/.config/nvim/init.lua
ln -sfTv $root/config/waybar          ~/.config/waybar
ln -sfTv $root/config/wofi            ~/.config/wofi
ln -sfTv $root/config/user-dirs.dirs  ~/.config/user-dirs.dirs
ln -sfTv $root/config/bashrc          ~/.bashrc
ln -sfTv $root/config/bash_profile    ~/.bash_profile

cat << EOF | sudo systemctl edit --stdin getty@tty1.service
[Service]
ExecStart=
ExecStart=-/usr/bin/agetty -o '-p -f -- \u' --noclear --autologin $USER %I $TERM
EOF

sudo sed '/HandleLidSwitch/ { s/#//; s/=.*$/=ignore/; }' -i /etc/systemd/logind.conf
sudo sed '/HandlePowerKey/ { s/#//; s/=.*$/=ignore/; }' -i /etc/systemd/logind.conf

nvim -c :UpdatePlugins -c :q

systemctl --user --now enable pipewire pipewire-pulse wireplumber
sudo systemctl enable --now bluetooth

gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita'

fastfetch

