#!/bin/bash

set -ouex pipefail

# Copiar archivos del sistema
cp -avf "/ctx/system_files"/. /

# Activar repositorios COPR necesarios para Niri y Noctalia
dnf5 -y copr enable yalter/niri
dnf5 -y copr enable errornointernet/quickshell

# Instalar Niri, herramientas esenciales y Noctalia Shell
dnf5 install -y \
    niri \
    xwayland-satellite \
    xdg-desktop-portal-gtk \
    xdg-desktop-portal-gnome \
    alacritty \
    fuzzel \
    swaybg \
    noctalia-shell

# Desactivar repositorios COPR para mantener limpio el sistema
dnf5 -y copr disable yalter/niri
dnf5 -y copr disable errornointernet/quickshell

# Activar servicio de contenedores
systemctl enable podman.socket
