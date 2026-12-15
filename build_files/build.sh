#!/bin/bash

set -ouex pipefail

# Copiar archivos del sistema
cp -avf "/ctx/system_files"/. /

# Activar repositorios COPR necesarios para Niri y Quickshell
dnf5 -y copr enable yalter/niri
dnf5 -y copr enable errornointernet/quickshell

# Instalar Niri, Quickshell y herramientas esenciales
dnf5 install -y \
    niri \
    xwayland-satellite \
    xdg-desktop-portal-gnome \
    alacritty \
    fuzzel \
    swaybg \
    quickshell

# Descargar Noctalia Shell en /etc/skel/.config/quickshell/noctalia-shell
mkdir -p /etc/skel/.config/quickshell/noctalia-shell
curl -L https://github.com/noctalia-dev/noctalia-shell/releases/latest/download/noctalia-latest.tar.gz | tar -xz -C /etc/skel/.config/quickshell/noctalia-shell

# Desactivar repositorios COPR para mantener limpio el sistema
dnf5 -y copr disable yalter/niri
dnf5 -y copr disable errornointernet/quickshell

# Activar servicio de contenedores
systemctl enable podman.socket
