# DeguOS 26

**Beyond Today's Technology.**

DeguOS is a Debian 13-based Linux distribution designed to provide a modern desktop experience with KDE Plasma, carefully selected applications, custom artwork, and a clean interface.

## Features

- Debian 13 (Trixie) base
- KDE Plasma 6 desktop
- Wayland support
- SDDM login manager
- GRUB Stylish boot theme
- SilentSDDM login theme
- Kaze Dark icon theme
- Custom DeguOS wallpapers
- APT and Flatpak support
- KDE Discover software center

## Included Applications

| Application | Purpose |
|---|---|
| Dolphin | File Manager |
| Konsole | Terminal |
| Gwenview | Image Viewer |
| Okular | Document Viewer |
| Ark | Archive Manager |
| Spectacle | Screenshot Tool |
| System Settings | Desktop Configuration |
| Plasma System Monitor | System Monitoring |
| Discover | Software Center |
| Firefox ESR | Web Browser |
| Haruna | Media Player |
| KWrite | Text Editor |
| Sweeper | System Cleaner |
| Bluedevil | Bluetooth Management |
| PowerDevil | Power Management |

##  Repositories
- [DeguOS Wallpapers](https://github.com/deguos/wallpapers)
- [Kaze Icon Theme](https://github.com/2O48/Kaze)
- [GRUB Themes](https://github.com/vinceliuice/grub2-themes)
- [SilentSDDM](https://github.com/uiriansan/SilentSDDM)

## Installation

### 1. Clone the DMPSS repository

```bash
git clone https://github.com/deguos/DMPSS.git
```

### 2. Switch to root

```bash
su -
```

### 3. Create the installation script

```bash
nano install-deguos.sh
```

Paste the installation script into the editor, then save using `Ctrl + O`, press `Enter`, and exit with `Ctrl + X`.

### 4. Make the script executable

```bash
chmod +x install-deguos.sh
```

### 5. Run the installer

```bash
./install-deguos.sh
```

**Note:** Run these commands from the directory containing `install-deguos.sh`. If the script is inside the cloned DMPSS folder, enter that folder first using `cd DMPSS`.

## Software Management

DeguOS supports:

- APT for Debian packages.
- Flatpak for additional applications.
- KDE Discover for graphical software management.

Flathub:

```bash
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
```

## Technology

| Component | Technology |
|---|---|
| Base | Debian 13 |
| Desktop | KDE Plasma 6 |
| Display Server | Wayland |
| Window Manager | KWin |
| Display Manager | SDDM |
| Bootloader | GRUB |
| Package Manager | APT |
| Additional Apps | Flatpak |

## Important Notes

- A fresh Debian 13 CLI installation is recommended.
- An active internet connection is required.
- Back up important data before installation.
- Test the SDDM theme before using it as your default login screen.
- Keep original GRUB and SDDM themes as recovery options.

## Credits

DeguOS uses and builds upon open-source projects. Thanks to the developers and communities behind Debian, KDE Plasma, Kaze, GRUB Themes, and SilentSDDM.

## License

Licensing for DeguOS components and bundled third-party projects may differ. Check each project's license before redistribution.

---

**DeguOS 26 — Beyond Today's Technology.**
