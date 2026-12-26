# DeguOS 26 (ABASAN AL-KABIRA)
### Minimal KDE Plasma Installer

## Features

- KDE Plasma 6 desktop environment
- Wayland session support
- SDDM display manager
- GRUB Stylish boot theme
- SilentSDDM login theme
- Kaze Dark icon theme
- Custom DeguOS wallpapers
- APT and Flatpak support
- KDE Discover software center
- NetworkManager integration
- KDE desktop utilities and applications

## Included Applications

| Application | Purpose |
|---|---|
| Dolphin | File Manager |
| Konsole | Terminal Emulator |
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
| Plasma NetworkManager | Network Management |

## DeguOS Repositories

| Project | Repository |
|---|---|
| DMPSS Installer | [DMPSS](https://github.com/deguos/DMPSS) |
| Wallpapers | [DeguOS Wallpapers](https://github.com/deguos/wallpapers) |
| Icon Theme | [Kaze](https://github.com/deguos/Kaze) |
| GRUB Theme | [DeguOS GRUB Themes](https://github.com/deguos/grub2-themes) |
| Login Theme | [SilentSDDM](https://github.com/deguos/SilentSDDM) |

## Installation

**Requirements**
- Debian 13 (Trixie)
- Working internet connection
- Root access
- A system capable of running KDE Plasma 6

### 1. Clone the DMPSS repository

```bash
git clone https://github.com/deguos/DMPSS.git
```

### 2. Enter the repository directory

```bash
cd DMPSS
```

### 3. Switch to root

```bash
su -
```

### 4. Return to the DMPSS directory

After switching to root, navigate back to the directory where you cloned DMPSS:

```bash
cd /path/to/DMPSS
```

Replace `/path/to/DMPSS` with the actual location of your cloned repository.

### 5. Run the installer

If `install-deguos.sh` is already included in the repository:

```bash
chmod +x install-deguos.sh
./install-deguos.sh
```

If it is not included, create it first:

```bash
nano install-deguos.sh
```

Paste the installer script, save with `Ctrl + O`, press `Enter`, and exit with `Ctrl + X`. Then run the two commands above.

**Important:** Review the installer and keep a recovery option available before applying bootloader or login-screen changes. Test the SDDM theme before rebooting.

## Software Management

DeguOS provides multiple ways to install and manage software:

- **APT:** Native Debian package management.
- **Flatpak:** Additional applications from Flathub.
- **KDE Discover:** Graphical software management.

### Flathub

The installer configures Flathub using:

```bash
flatpak remote-add --if-not-exists flathub \
https://dl.flathub.org/repo/flathub.flatpakrepo
```

## Technology Stack

| Component | Technology |
|---|---|
| Base Distribution | Debian 13 (Trixie) |
| Desktop Environment | KDE Plasma 6 |
| Display Server | Wayland support |
| Window Manager | KWin |
| Display Manager | SDDM |
| Bootloader | GRUB |
| Package Manager | APT |
| Additional Package System | Flatpak |
| Software Center | KDE Discover |
| Network Management | NetworkManager |
| Icon Theme | Kaze Dark |

## Project Identity

**Name:** DeguOS 26  
**Release Label:** ABASAN AL-KABIRA  
**Desktop:** KDE Plasma 6  

## Thanks


---

**DeguOS 26 — Beyond Today's Technology.**
