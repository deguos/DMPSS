# DeguOS 26

**A modern, lightweight Debian-based Linux distribution powered by KDE Plasma.**

DeguOS is a customized Debian 13 experience featuring a carefully selected collection of KDE applications, custom artwork, icon themes, and a personalized boot and login experience.

## ✨ Features

- **Base System:** Debian 13 (Trixie)
- **Desktop Environment:** KDE Plasma 6
- **Display Server:** Wayland
- **Display Manager:** SDDM
- **Bootloader:** GRUB with Stylish theme
- **Icon Theme:** Kaze Dark
- **Login Theme:** SilentSDDM
- **Wallpapers:** Official DeguOS Wallpapers
- **Package Management:** APT and Flatpak
- **Software Store:** KDE Discover

## 🖥️ Included Applications

| Application | Purpose |
|---|---|
| Dolphin | File Manager |
| Konsole | Terminal |
| Gwenview | Image Viewer |
| Okular | Document Viewer |
| Ark | Archive Manager |
| Spectacle | Screenshot Tool |
| KDE System Settings | System Configuration |
| Plasma System Monitor | System Monitoring |
| Discover | Software Center |
| Firefox ESR | Web Browser |
| Haruna | Media Player |
| KWrite | Text Editor |
| Sweeper | System Cleaner |
| Bluetooth | Bluedevil |
| Power Management | PowerDevil |

## 🎨 DeguOS Artwork

DeguOS includes its own visual identity:

- **Kaze Dark:** Custom icon theme.
- **GRUB Stylish:** Customized boot menu.
- **SilentSDDM:** Modern login screen.
- **DeguOS Wallpapers:** Official desktop backgrounds.

### Official Repositories

- [DeguOS Wallpapers](https://github.com/deguos/wallpapers)
- [Kaze Icon Theme](https://github.com/2O48/Kaze)
- [GRUB Themes](https://github.com/vinceliuice/grub2-themes)
- [SilentSDDM](https://github.com/uiriansan/SilentSDDM)

## ⚙️ Installation

### Requirements

- Debian 13 (Trixie), CLI installation.
- Internet connection.
- Root access.
- Compatible graphics hardware.

### Step 1: Download the installer

Download `install-deguos.sh` from this repository.

### Step 2: Run the installer

Open your Debian terminal and execute:

```bash
su -
nano install-deguos.sh
chmod +x install-deguos.sh
./install-deguos.sh
```

Paste the installation script into the file, save it, and execute it.

The installer will configure KDE Plasma, install applications, download DeguOS artwork, configure themes, and enable essential services.

### Step 3: Reboot

The installer will ask whether you want to reboot. Confirm when installation is complete.

## 📦 Software Management

DeguOS uses:

- **APT:** Debian package management.
- **Flatpak:** Additional application distribution.
- **Discover:** Graphical software management.

Flathub is configured automatically by the installer.

## 🛠️ Technology Stack

| Component | Technology |
|---|---|
| Linux Distribution Base | Debian 13 |
| Desktop Environment | KDE Plasma |
| Window Manager | KWin |
| Display Server | Wayland |
| Display Manager | SDDM |
| Bootloader | GRUB |
| Package Manager | APT |
| Additional Packages | Flatpak |

## ⚠️ Important Notes

- This installer is intended for a fresh Debian 13 CLI installation.
- A working internet connection is required.
- Back up important data before installation.
- Test the SilentSDDM theme before using it as your permanent login screen.
- Keep a working GRUB recovery option.
- Custom themes do not remove all original Debian and KDE theme files.
- Hardware compatibility and performance depend on your system.

## 📜 Credits

DeguOS builds upon the work of the Debian, KDE, and open-source communities.

Special thanks to the developers of Kaze, GRUB2 Themes, and SilentSDDM.

## 📄 License

DeguOS installation scripts and original artwork are distributed under the license specified in their respective repositories. Third-party components retain their original licenses.

---

**DeguOS 26 — Beyond Today's Technology.**
