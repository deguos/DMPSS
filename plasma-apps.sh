
#!/usr/bin/env bash

# ==========================================================
# deguOS 26 — KDE Plasma Applications Installer
# Debian 13 (Trixie)
# Maintainer: Awaiz Azam
# ==========================================================

set -Eeuo pipefail

# Root permission check
if [[ "$EUID" -ne 0 ]]; then
    if command -v sudo >/dev/null 2>&1; then
        exec sudo -E bash "$0" "$@"
    fi

    echo "ERROR: Run this script as root."
    exit 1
fi

echo "=========================================="
echo " deguOS 26 — Plasma Applications"
echo "=========================================="

# Enable automatic time synchronization when available
if command -v timedatectl >/dev/null 2>&1; then
    timedatectl set-ntp true 2>/dev/null || true
fi

echo
echo "[1/3] Checking system clock..."

date -u

echo
echo "[2/3] Updating APT package indexes..."

# Retry temporary repository/signature timing errors.
APT_UPDATED=false

for attempt in 1 2 3; do
    echo "APT update attempt: $attempt/3"

    if apt-get \
        -o Acquire::Retries=3 \
        -o Acquire::http::Timeout=30 \
        update; then
        APT_UPDATED=true
        break
    fi

    if [[ "$attempt" -lt 3 ]]; then
        echo "APT update failed. Retrying in 30 seconds..."
        sleep 30
    fi
done

if [[ "$APT_UPDATED" != true ]]; then
    echo
    echo "ERROR: APT update failed."
    echo "Check system time, NTP synchronization and Debian repository signatures."
    exit 1
fi

echo
echo "[3/3] Installing KDE Plasma applications..."

apt-get install -y --no-install-recommends \
    git \
    imagemagick \
    fontconfig \
    libkf6config-bin \
    plasma-desktop \
    plasma-workspace \
    plasma-workspace-wayland \
    kwin-wayland \
    sddm \
    systemsettings \
    dolphin \
    dolphin-plugins \
    konsole \
    gwenview \
    okular \
    ark \
    spectacle \
    plasma-systemmonitor \
    plasma-discover \
    plasma-discover-backend-flatpak \
    flatpak \
    bluedevil \
    powerdevil \
    plasma-nm \
    plasma-pa \
    network-manager \
    haruna \
    firefox-esr \
    kwrite \
    sweeper \
    libqt6svg6 \
    qml6-module-qtquick-virtualkeyboard \
    qml6-module-qtmultimedia \
    qt6-image-formats-plugins

echo
echo "=========================================="
echo " Plasma installation completed!"
echo "=========================================="
