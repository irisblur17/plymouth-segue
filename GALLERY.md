# Segue for Plymouth · Gallery

[Install](README.md#install) · [Full-screen animation](preview/segue.gif) · [4K boot demo · MP4, 12 s](preview/segue-boot.mp4) · [Capture notes](TESTING.md#preview-captures)

[![Full-screen animation from disk unlock to boot progress](preview/segue.gif)](preview/progress.png)

## Logo picker

Open a logo to see it at boot. The name beneath it is the exact argument for `./install.sh`. For example, `sudo ./install.sh linuxmint` copies the Linux Mint artwork. [Activate the theme and rebuild your initramfs](README.md#install) to see it on the next boot.

| Arch Linux | CachyOS | Debian | elementary OS |
| :---: | :---: | :---: | :---: |
| [![Arch Linux](preview/gallery/arch-detail.png)](preview/progress.png)<br>`arch` | [![CachyOS](preview/gallery/cachyos-detail.png)](preview/gallery/cachyos.png)<br>`cachyos` | [![Debian](preview/gallery/debian-detail.png)](preview/gallery/debian.png)<br>`debian` | [![elementary OS](preview/gallery/elementary-detail.png)](preview/gallery/elementary.png)<br>`elementary` |
| **EndeavourOS** | **Fedora** | **Gentoo** | **Tux** |
| [![EndeavourOS](preview/gallery/endeavouros-detail.png)](preview/gallery/endeavouros.png)<br>`endeavouros` | [![Fedora](preview/gallery/fedora-detail.png)](preview/gallery/fedora.png)<br>`fedora` | [![Gentoo](preview/gallery/gentoo-detail.png)](preview/gallery/gentoo.png)<br>`gentoo` | [![Tux](preview/gallery/linux-detail.png)](preview/gallery/linux.png)<br>`linux` |
| **Linux Mint** | **Manjaro** | **NixOS** | **openSUSE** |
| [![Linux Mint](preview/gallery/linuxmint-detail.png)](preview/gallery/linuxmint.png)<br>`linuxmint` | [![Manjaro](preview/gallery/manjaro-detail.png)](preview/gallery/manjaro.png)<br>`manjaro` | [![NixOS](preview/gallery/nixos-detail.png)](preview/gallery/nixos.png)<br>`nixos` | [![openSUSE](preview/gallery/opensuse-detail.png)](preview/gallery/opensuse.png)<br>`opensuse` |
| **Pop!_OS** | **Ubuntu** | **Void Linux** | **Zorin OS** |
| [![Pop!_OS](preview/gallery/popos-detail.png)](preview/gallery/popos.png)<br>`popos` | [![Ubuntu](preview/gallery/ubuntu-detail.png)](preview/gallery/ubuntu.png)<br>`ubuntu` | [![Void Linux](preview/gallery/voidlinux-detail.png)](preview/gallery/voidlinux.png)<br>`voidlinux` | [![Zorin OS](preview/gallery/zorin-detail.png)](preview/gallery/zorin.png)<br>`zorin` |

These are captures of the same Plymouth theme with different artwork. Arch Linux and openSUSE use 4K, Fedora uses 1440p and the other examples use 1080p. All captures use the Arch Linux Plymouth package. A logo here does not imply testing on that distribution. [All logos on one sheet](preview/logos.png)

## Disk unlock and startup

The logo stays centered. The field and bar share a center line 10% of the screen height from the bottom. Each detail opens the full 3840 × 2160 frame.

| Stage | Detail | What changes |
| --- | :---: | --- |
| [Waiting](preview/unlock.png) | [![Empty password field](preview/field.png)](preview/unlock.png) | The caret blinks. You can type right away. |
| [Typing](preview/typing.png) | [![Password dots and a bright arrow](preview/entry.png)](preview/typing.png) | The hint disappears and the arrow brightens. |
| [Starting Linux](preview/progress.png) | [![White fill on a gray track](preview/bar.png)](preview/progress.png) | The fill has a flat leading edge and the track has rounded ends. |

The MP4 starts in [Segue for GRUB](https://github.com/irisblur17/grub-segue) and continues into Plymouth. It combines QEMU captures with dummy input and staged progress. Timing is condensed.

[How boot progress works](GUIDE.md#boot-progress-and-shutdown) · [Artwork credits](CREDITS.md)
