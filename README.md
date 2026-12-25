# DeguOS 26

**DeguOS Plasma Edition Scrip**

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

## Thanks


