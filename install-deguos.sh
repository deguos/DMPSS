
#!/bin/bash
set -e

# ==========================================
# DeguOS 26 - Minimal KDE Plasma Installation
# Base: Debian 13
# ==========================================

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root: su -"
    exit 1
fi

WORKDIR=$(mktemp -d)
trap 'rm -rf "$WORKDIR"' EXIT

echo "Updating Debian packages..."
apt update

# ==========================================
# KDE PLASMA AND APPLICATIONS
# ==========================================

echo "Installing DeguOS KDE Plasma..."

apt install -y --no-install-recommends \
    git \
    imagemagick \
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

# ==========================================
# KAZE ICON THEME
# ==========================================

echo "Downloading Kaze icon theme..."

git clone --depth 1 \
    https://github.com/2O48/Kaze.git \
    "$WORKDIR/Kaze"

install -d /usr/share/icons

cp -a "$WORKDIR/Kaze/Kaze-dark" /usr/share/icons/

echo "Setting Kaze-dark as default..."

kwriteconfig6 \
    --file /etc/xdg/kdeglobals \
    --group Icons \
    --key Theme Kaze-dark

install -d /etc/skel/.config

kwriteconfig6 \
    --file /etc/skel/.config/kdeglobals \
    --group Icons \
    --key Theme Kaze-dark

# ==========================================
# DEGUOS WALLPAPERS
# ==========================================

echo "Downloading DeguOS wallpapers..."

git clone --depth 1 \
    https://github.com/deguos/wallpapers.git \
    "$WORKDIR/wallpapers"

install -d /usr/share/backgrounds/deguos

find "$WORKDIR/wallpapers" -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' \
       -o -iname '*.png' -o -iname '*.webp' \) \
    -exec cp -n {} /usr/share/backgrounds/deguos/ \;

# ==========================================
# GRUB STYLISH THEME
# ==========================================

echo "Downloading GRUB themes..."

git clone --depth 1 \
    https://github.com/vinceliuice/grub2-themes.git \
    "$WORKDIR/grub2-themes"

echo "Installing GRUB Stylish..."

chmod +x "$WORKDIR/grub2-themes/install.sh"

"$WORKDIR/grub2-themes/install.sh" -t stylish

# ==========================================
# SILENT SDDM THEME
# ==========================================

echo "Downloading SilentSDDM..."

git clone --depth 1 \
    https://github.com/uiriansan/SilentSDDM.git \
    "$WORKDIR/SilentSDDM"

echo "Installing SilentSDDM..."

install -d /usr/share/sddm/themes/silent

cp -a "$WORKDIR/SilentSDDM/." \
    /usr/share/sddm/themes/silent/

echo "Installing SilentSDDM fonts..."

if [ -d /usr/share/sddm/themes/silent/fonts ]; then
    install -d /usr/share/fonts
    cp -a /usr/share/sddm/themes/silent/fonts/. \
        /usr/share/fonts/
fi

fc-cache -f

echo "Configuring SilentSDDM..."

install -d /etc/sddm.conf.d

cat > /etc/sddm.conf.d/99-deguos-theme.conf <<'EOF'
[General]
InputMethod=qtvirtualkeyboard
GreeterEnvironment=QML2_IMPORT_PATH=/usr/share/sddm/themes/silent/components/,QT_IM_MODULE=qtvirtualkeyboard

[Theme]
Current=silent
EOF

# ==========================================
# FLATHUB
# ==========================================

echo "Adding Flathub repository..."

flatpak remote-add --if-not-exists flathub \
    https://dl.flathub.org/repo/flathub.flatpakrepo

# ==========================================
# SYSTEM SERVICES
# ==========================================

echo "Enabling essential services..."

systemctl enable NetworkManager
systemctl enable sddm
systemctl set-default graphical.target

# ==========================================
# COMPLETION
# ==========================================

echo "=========================================="
echo "       DEGUOS 26 INSTALLATION COMPLETE"
echo "=========================================="
echo "KDE Plasma: Installed"
echo "Kaze Dark: Installed"
echo "DeguOS Wallpapers: Installed if available"
echo "GRUB Stylish: Installed"
echo "SilentSDDM: Installed and configured"
echo "Flathub: Configured"
echo "=========================================="

echo "IMPORTANT:"
echo "Test SilentSDDM before rebooting."
echo "Run the theme's test.sh from its repository."
echo "=========================================="

read -r -p "Reboot now? [y/N] " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    reboot
fi
