
#!/usr/bin/env bash

# ==========================================================
# deguOS 26 — KDE Plasma Applications Installer
# Base: Debian 13 (Trixie)
# Desktop: KDE Plasma 6
# Maintainer: Awaiz Azam
# ==========================================================

set -Eeuo pipefail

readonly SCRIPT_NAME="deguOS Plasma Applications"

# ----------------------------------------------------------
# Root check
# ----------------------------------------------------------

if [[ "$EUID" -ne 0 ]]; then
    echo "ERROR: Please run this script as root."
    exit 1
fi

echo "=========================================="
echo " $SCRIPT_NAME"
echo "=========================================="

# ----------------------------------------------------------
# Step 1: System clock synchronization
# ----------------------------------------------------------

echo
echo "[1/3] Synchronizing system clock..."

if command -v timedatectl >/dev/null 2>&1; then
    timedatectl set-ntp true || true
else
    echo "ERROR: timedatectl is unavailable."
    exit 1
fi

SYNCED=false

for attempt in {1..60}; do
    if [[ "$(timedatectl show -p NTPSynchronized --value 2>/dev/null)" == "yes" ]]; then
        SYNCED=true
        break
    fi

    sleep 1
done

date -u

if [[ "$SYNCED" != true ]]; then
    echo "ERROR: System clock is not synchronized."
    echo "Check NTP service and your virtual machine clock."
    exit 1
fi

echo "System clock synchronized."

# ----------------------------------------------------------
# Step 2: Update APT repositories
# ----------------------------------------------------------

echo
echo "[2/3] Updating APT repositories..."

apt-get \
    -o APT::Update::Error-Mode=any \
    -o Acquire::Retries=3 \
    -o Acquire::http::Timeout=30 \
    update

echo "APT repositories updated successfully."

# ----------------------------------------------------------
# Step 3: Install KDE Plasma applications
# ----------------------------------------------------------

echo
echo "[3/3] Installing KDE Plasma 6..."

apt-get install -y --no-install-recommends \
    git \
    imagemagick \
    fontconfig \
    libkf6config-bin \
    plasma-desktop \
    plasma-workspace \
    kwin-wayland \
    sddm \
    systemsettings \
    dolphin \
    dolphin-plugins \
    konsole \
    gwenview \
    okular \
    ark \
    kde-spectacle \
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

# ----------------------------------------------------------
# Completion
# ----------------------------------------------------------

echo
echo "=========================================="
echo " Installation completed successfully!"
echo " deguOS 26 — KDE Plasma 6"
echo "=========================================="
