#!/bin/bash

set -ouex pipefail

### 1) Copiar tus archivos de configuración (carpeta system_files del repositorio)
if [ -d /ctx/system_files ]; then
    cp -avf /ctx/system_files/. /
fi

### 2) Niri + Noctalia (todo desde los repositorios oficiales de Fedora, sin COPR)
# - noctalia: la versión 5 ya es una aplicación nativa y se llama "noctalia"
#   (ya no existe "noctalia-shell" ni hace falta quickshell)
# - xdg-desktop-portal-gnome: lo usa Niri para compartir pantalla y capturas
dnf5 install -y \
    niri \
    xwayland-satellite \
    xdg-desktop-portal-gnome \
    noctalia

### 3) Extras útiles para laptop
# - alacritty: terminal ligera (atajo Super+T)
# - brightnessctl: control de brillo de la pantalla
# - wl-clipboard: portapapeles en Wayland
dnf5 install -y \
    alacritty \
    brightnessctl \
    wl-clipboard

### 4) Servicios
systemctl enable podman.socket

### 5) Limpieza
dnf5 clean all
