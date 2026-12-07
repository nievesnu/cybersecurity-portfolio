#!/bin/bash
# Instala mi entorno de herramientas de ciberseguridad.
# Pensado para distribuciones basadas en Debian con apt (Kali, Debian, Ubuntu).
# Solo se listan herramientas: apt instala por su cuenta las librerías que necesitan.
# Uso: chmod +x ciberseguridad.sh && ./ciberseguridad.sh

set -euo pipefail

sudo apt update
sudo apt install -y \
  dirb \
  john \
  gnupg \
  gpgsm \
  libimage-exiftool-perl \
  imagemagick \
  graphicsmagick \
  bind9-host \
  bind9-dnsutils \
  iputils-ping \
  iproute2 \
  apparmor \
  bubblewrap \
  file \
  binutils
