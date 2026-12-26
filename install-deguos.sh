```bash
#!/bin/bash
set -Eeuo pipefail

# ==========================================================
# DeguOS 26 (ABASAN AL-KABIRA)- Minimal KDE Plasma Installer
# ==========================================================

if [[ "$EUID" -ne 0 ]]; then
    echo "Please run as root:"
    echo "su -"
    exit 1
fi

WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

# DeguOS repositories
KAZE_REPO="https://github.com/deguos/Kaze.git"
WALLPAPER_REPO="https://github.com/deguos/wallpapers.git"
GRUB_REPO="https://github.com/deguos/grub2-themes.git"
SDDM_REPO="https://github.com/deguos/SilentSDDM.git"

echo "=========================================="
echo "       DEGUOS 26 ABASAN AL-KABIRA"
echo "=========================================="

# ==========================================
# UPDATE SYSTEM
# ==========================================

echo "[1/9] Updating Debian packages..."

apt update

# ==========================================
# KDE PLASMA AND APPLICATIONS
# ==========================================

echo "[2/9] Installing KDE Plasma and applications..."

apt install -y --no-install-recommends \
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

# ==========================================
# KAZE DARK ICON THEME
# ==========================================

echo "[3/9] Installing Kaze Dark icons..."

git clone --depth 1 "$KAZE_REPO" "$WORKDIR/Kaze"

if [[ ! -d "$WORKDIR/Kaze/Kaze-dark" ]]; then
    echo "ERROR: Kaze-dark directory was not found."
    exit 1
fi

install -d /usr/share/icons
cp -a "$WORKDIR/Kaze/Kaze-dark" /usr/share/icons/

# Set Kaze Dark as the default icon theme
install -d /etc/xdg
kwriteconfig6 \
    --file /etc/xdg/kdeglobals \
    --group Icons \
    --key Theme Kaze-dark

# Set default icon theme for new users
install -d /etc/skel/.config
kwriteconfig6 \
    --file /etc/skel/.config/kdeglobals \
    --group Icons \
    --key Theme Kaze-dark

# ==========================================
# DEGUOS WALLPAPERS
# ==========================================

echo "[4/9] Installing DeguOS wallpapers..."

git clone --depth 1 "$WALLPAPER_REPO" "$WORKDIR/wallpapers"

install -d /usr/share/backgrounds/deguos

find "$WORKDIR/wallpapers" -type f \
    \( -iname '*.jpg' -o -iname '*.jpeg' \
       -o -iname '*.png' -o -iname '*.webp' \) \
    -exec cp -n {} /usr/share/backgrounds/deguos/ \;

# ==========================================
# GRUB STYLISH THEME
# ==========================================

echo "[5/9] Installing DeguOS GRUB Stylish theme..."

git clone --depth 1 "$GRUB_REPO" "$WORKDIR/grub2-themes"

if [[ ! -f "$WORKDIR/grub2-themes/install.sh" ]]; then
    echo "ERROR: GRUB install.sh was not found."
    exit 1
fi

chmod +x "$WORKDIR/grub2-themes/install.sh"

"$WORKDIR/grub2-themes/install.sh" -t stylish

# ==========================================
# SILENT SDDM THEME
# ==========================================

echo "[6/9] Installing DeguOS SilentSDDM theme..."

git clone --depth 1 "$SDDM_REPO" "$WORKDIR/SilentSDDM"

SDDM_THEME="/usr/share/sddm/themes/silent"

install -d "$SDDM_THEME"
cp -a "$WORKDIR/SilentSDDM"/. "$SDDM_THEME"/

# Install theme fonts
if [[ -d "$SDDM_THEME/fonts" ]]; then
    install -d /usr/share/fonts
    cp -a "$SDDM_THEME/fonts"/. /usr/share/fonts/
    fc-cache -f
fi

# Configure SilentSDDM
install -d /etc/sddm.conf.d

cat > /etc/sddm.conf.d/99-deguos-theme.conf <<'EOF'
[General]
InputMethod=qtvirtualkeyboard
GreeterEnvironment=QML2_IMPORT_PATH=/usr/share/sddm/themes/silent/components/,QT_IM_MODULE=qtvirtualkeyboard

[Theme]
Current=silent
EOF

echo "SilentSDDM installed."
echo "IMPORTANT: Test the login theme before rebooting:"
echo "cd $SDDM_THEME && ./test.sh"

# ==========================================
# FLATPAK AND FLATHUB
# ==========================================

echo "[7/9] Configuring Flatpak and Flathub..."

flatpak remote-add --if-not-exists flathub \
    https://dl.flathub.org/repo/flathub.flatpakrepo

# ==========================================
# SYSTEM SERVICES
# ==========================================

echo "[8/9] Enabling system services..."

systemctl enable NetworkManager
systemctl enable sddm
systemctl set-default graphical.target

# ==========================================
# COMPLETION
# ==========================================

echo "[9/9] Installation completed."

echo "=========================================="
echo "       DEGUOS 26 ABASAN AL-KABIRA"
echo "=========================================="
echo "Desktop: KDE Plasma 6"
echo "Session: Wayland"
echo "Display Manager: SDDM"
echo "Icons: Kaze Dark"
echo "Wallpapers: DeguOS"
echo "Boot Theme: GRUB Stylish"
echo "Login Theme: SilentSDDM"
echo "Software: APT + Flatpak"
echo "=========================================="

echo "IMPORTANT:"
echo "1. Test SilentSDDM before rebooting."
echo "2. Check GRUB configuration before restarting."
echo "3. Keep a recovery option available."
echo "=========================================="

read -r -p "Reboot now? [y/N] " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
    reboot
fi
```
