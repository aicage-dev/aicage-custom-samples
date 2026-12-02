#!/usr/bin/env bash
set -euo pipefail

export PLAYWRIGHT_BROWSERS_PATH=/opt/playwright-browsers

if command -v dpkg >/dev/null 2>&1; then
  # *** Debian/Ubuntu ***
  npm install --global playwright
  playwright install --with-deps chromium
elif command -v rpm >/dev/null 2>&1; then
  # *** RedHat/Fedora ***
  dnf install -y \
    alsa-lib \
    atk \
    at-spi2-atk \
    cups-libs \
    dbus-glib \
    fontconfig \
    freetype \
    glib2 \
    gtk3 \
    libX11 \
    libXcomposite \
    libXdamage \
    libXext \
    libXfixes \
    libXrandr \
    libdrm \
    libgbm \
    libxkbcommon \
    mesa-libgbm \
    nss \
    pango \
    xorg-x11-server-Xvfb
  dnf clean all
  npm install --global playwright
  playwright install chromium
elif command -v pacman >/dev/null 2>&1; then
  # *** Arch ***
  pacman -Sy --noconfirm --needed \
    alsa-lib \
    at-spi2-atk \
    cairo \
    cups \
    dbus-glib \
    gtk3 \
    libxcomposite \
    libxdamage \
    libxkbcommon \
    libxrandr \
    mesa \
    nss \
    pango
  pacman -Scc --noconfirm
  npm install --global playwright
  playwright install chromium
else
  echo "Unsupported distro" >&2
  exit 1
fi

cat >/etc/profile.d/playwright.sh <<'PLAYWRIGHT'
export PLAYWRIGHT_BROWSERS_PATH=/opt/playwright-browsers
PLAYWRIGHT

npm cache clean --force

echo "playwright version output:"
playwright --version
