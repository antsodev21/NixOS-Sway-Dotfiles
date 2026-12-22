#!/bin/bash
cat ascii_art.txt

#==COPIA-DE-DOTFILES==#
# Primero se copian los archivos de .config
mkdir ~/.config
cp -r config/* ~/.config/

# Copia la configuracion de NixOS
sudo cp configuration.nix /etc/nixos/configuration.nix

# Aplicacion de la Config
sudo nix-channel --update && sudo nixos-rebuild switch --upgrade

# Creacion de directorios del home
xdg-user-dirs-update

#==PREPARA-FISH==#
fish << 'EOF'
# Instala el gestor de plugins fisher
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher

# Instala plugins adicionales
fisher install jorgebucaran/fisher
fisher install IlanCosman/tide@v6
EOF

# Instala mis programas en flatpak
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install org.raspberrypi.rpi-imager retroarch ru.linux_gaming.PortProton org.vinegarhq.Sober org.kde.Platform/x86_64/6.10
flatpak remote-add --user --if-not-exists freesmlauncher https://flatpak.freesmlauncher.org/freesmlauncher.flatpakrepo
flatpak install --user freesmlauncher org.freesmlauncher.FreesmLauncher

# Avisa de la existencia de mis apps en AppImage
echo "No olvides instalar Osu! desde AppImage"
