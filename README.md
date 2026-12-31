# Segue for Plymouth

A monochrome [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/) theme with a choice of 16 white Linux logos. Your logo stays centered as the disk password field gives way to a progress bar. Use it on its own or pair it with [Segue for GRUB](https://github.com/irisblur17/grub-segue) or [Segue for rEFInd](https://github.com/irisblur17/refind-segue).

![Segue in Plymouth, from the Arch mark through disk unlock to boot progress](preview/segue.gif)

[Download ZIP](https://github.com/irisblur17/plymouth-segue/archive/refs/heads/main.zip) · [Logos](#choose-a-logo) · [Install](#install) · [4K screenshots](#disk-unlock) · [Why Segue](#why-segue) · [Credits](#credits)

## Disk unlock

The password field and progress bar share the same center line, 10% of the screen height from the bottom. Select a detail to open the full 3840 × 2160 frame.

| Waiting for input | Typing | Starting Linux |
| :---: | :---: | :---: |
| [![Password field](preview/field.png)](preview/unlock.png) | [![Password dots and arrow](preview/entry.png)](preview/typing.png) | [![Boot progress](preview/bar.png)](preview/progress.png) |

- **Press Enter to submit.** The compact field accepts input as soon as it appears. The caret blinks softly and the arrow brightens as you type. Plymouth handles the password and gives Segue a dot count. The field displays up to 15 dots without limiting input.
- **Retries and extra prompts.** Segue shortens the first standard English systemd disk prompt to “Enter Disk Password”. Other disks, PIN requests and custom prompts keep their own text. Set `show_disk_name = 1;` in [segue.script](segue/segue.script) to keep the first disk name too.
- **Boot progress.** The bar starts when Plymouth reports the root filesystem transition, including on systems without a password prompt. The fill has a flat leading edge and the track has rounded ends. Segue smooths Plymouth’s estimate and gives small early changes more space. It can pause or finish quickly. If the initramfs sends no root event, the logo stays on screen until handoff.
- **Shutdown and restart.** The screen stays black while Segue is active. Plymouth can still show prompts and messages. Press Esc to toggle the details view while Plymouth is responding.

The screenshots come from Plymouth 26.134.222 running in a diskless QEMU guest at 4K with 1× scaling. The animation condenses captured frames from a simulated unlock. The theme ends when Plymouth exits. Your login screen and wallpaper stay yours.

## Choose a logo

Arch is the default. Use `linux` for Tux or choose a distribution below. The labels are the exact names accepted by `./install.sh`. All choices share the same unlock field, progress bar and black shutdown screen.

![Arch, CachyOS, Debian, elementary, EndeavourOS, Fedora, Gentoo, Linux, Linux Mint, Manjaro, NixOS, openSUSE, Pop!_OS, Ubuntu, Void Linux and Zorin OS](preview/logos.png)

## Install

Start with a working Plymouth setup and the `script` plugin. On encrypted systems, check that you can unlock with your current theme and keep a recovery option available.

1. Download the ZIP and open the extracted directory, or clone the repository.

   ```sh
   git clone https://github.com/irisblur17/plymouth-segue.git
   cd plymouth-segue
   ```

2. List the logos and install one. Replace `fedora` with your choice or omit it for Arch.

   ```sh
   ./install.sh --list
   sudo ./install.sh fedora
   ```

   The installer copies the theme and one logo to `/usr/share/plymouth/themes/segue/`. It leaves your active theme, boot entries and initramfs alone. For packaging, use an absolute staging directory such as `DESTDIR="$pkgdir" ./install.sh fedora`.

3. Select `segue` and rebuild the initramfs using your distribution’s Plymouth tools. On [Arch Linux with mkinitcpio](https://wiki.archlinux.org/title/Plymouth), save the first command’s output for rollback.

   ```sh
   plymouth-set-default-theme
   sudo plymouth-set-default-theme -R segue
   ```

   Check the rebuild output before rebooting. A logo choice only changes the artwork. Distribution-specific activation steps may differ.

To switch logos or update Segue, repeat steps 2 and 3 with the desired logo. To restore your previous theme on Arch, run `sudo plymouth-set-default-theme -R PREVIOUS_THEME` with the name you saved.

## Why Segue

Segue started with a white Lenovo logo on a black screen. We wanted to carry that quiet, solid feel from power-on through [the boot picker](https://github.com/irisblur17/grub-segue) and disk unlock, all the way to the login screen.

Apple’s [Mac startup screen](https://support.apple.com/en-us/102535) inspired the fixed logo and the single progress bar beneath it. The [Mac login window](https://support.apple.com/en-us/102633) informed the password field. In Segue, the bar appears right where you typed your password, so your eyes can stay in one place.

## Credits

The [MIT license](LICENSE) covers the original theme code and artwork. See [artwork credits and licenses](CREDITS.md) for the distribution logos, font and arrow. Segue is an independent community project.

To regenerate the PNGs from the [SVG sources](artwork/), install librsvg, fontconfig and Inter, then run `sh render.sh`. See [testing notes](TESTING.md) for installation checks and the VM preview steps.
