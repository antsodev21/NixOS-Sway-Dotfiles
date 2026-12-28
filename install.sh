#!/bin/bash
cat ascii_art.txt

#==CONFIGURACION-DE-NIXOS==#
# Copia la configuracion de NixOS donde debe estar
sudo cp configuration.nix /etc/nixos/configuration.nix

# Aplica la configuracion y actualiza los repositorios
sudo nix-channel --update && sudo nixos-rebuild switch --upgrade

#==CONFIGURACION-DE-FLATPAK==#
# Repositorios :
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak remote-add --user --if-not-exists freesmlauncher https://flatpak.freesmlauncher.org/freesmlauncher.flatpakrepo

# Programas :
flatpak install org.raspberrypi.rpi-imager retroarch ru.linux_gaming.PortProton org.vinegarhq.Sober org.kde.Platform/x86_64/6.10
flatpak install --user freesmlauncher org.freesmlauncher.FreesmLauncher

#==CONFIGURACIONES==#
# Copia los archivos de configuracion en ~/.config
mkdir ~/.config
cp -r config/* ~/.config/

# Crea las carpetas principales del Usuario
xdg-user-dirs-update

fish << 'EOF'
# Instala el gestor de plugins fisher
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher

# Instala plugins adicionales
fisher install jorgebucaran/fisher
fisher install IlanCosman/tide@v6
EOF

# Avisa de la existencia de mis apps en AppImage
echo "No olvides instalar Osu! desde AppImage"
