# Segue for Plymouth

A white logo on black, from disk unlock to Linux startup. The password field gives way to a progress bar in the same spot. Choose from **16 logos**.

[![Arch Linux stays centered while a disk password is entered and the progress bar fills](preview/unlock-detail.gif)](GALLERY.md)

[Download ZIP](https://github.com/irisblur17/plymouth-segue/archive/refs/heads/main.zip) · [Install](#install) · [Gallery](GALLERY.md) · [4K boot demo · MP4, 12 s](preview/segue-boot.mp4) · [Troubleshooting](GUIDE.md#troubleshooting)

## Gallery

The animation above zooms in on the unlock sequence. These full-screen captures show the layout at 4K. The QEMU demo uses simulated input and progress.

| Arch Linux · Disk unlock | openSUSE · Boot progress |
| :---: | :---: |
| [![Full screen with the Arch logo and password field](preview/typing.png)](preview/typing.png) | [![Full screen with the openSUSE logo and progress bar](preview/gallery/opensuse.png)](preview/gallery/opensuse.png) |

### Details

The bar appears where you typed your password. Open any close-up to see the full Arch Linux screen.

| Waiting for input | Typing | Starting Linux |
| :---: | :---: | :---: |
| [![Empty field with the Enter Disk Password hint](preview/gallery/waiting.png)](preview/unlock.png) | [![Six password dots, a caret and a right arrow](preview/gallery/typing.png)](preview/typing.png) | [![The progress bar with a flat leading edge](preview/gallery/loading.png)](preview/progress.png) |

## Choose a logo

[![Debian, Fedora, Tux, NixOS, openSUSE and Ubuntu in white](preview/gallery/marks.png)](GALLERY.md#logo-picker)

[See all 16 logos and their installer names](GALLERY.md#logo-picker). Arch Linux is the default. Choose `linux` for Tux. Your choice changes only the artwork. Follow the installation steps for the system you run.

## Install

Start with a working [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/) setup and its `script` plugin. If your disk is encrypted, verify that you can unlock it with your current theme and keep a recovery option available.

1. Extract the ZIP and open its directory, or clone the repository.

   ```sh
   git clone https://github.com/irisblur17/plymouth-segue.git
   cd plymouth-segue
   ```

2. List the logos and copy one theme to `/usr/share/plymouth/themes/segue/`. Replace `fedora` with your choice or omit it for Arch.

   ```sh
   ./install.sh --list
   sudo ./install.sh fedora
   ```

3. **Activate Segue and rebuild the initramfs.** The installer only copies files. [Check your setup](GUIDE.md#before-you-reboot) before switching themes. On [Arch Linux with mkinitcpio](https://wiki.archlinux.org/title/Plymouth), save the first command’s output for rollback, then run the second command.

   ```sh
   plymouth-set-default-theme
   sudo plymouth-set-default-theme -R segue
   ```

   On other distributions, use your distribution’s theme selector and initramfs tool. Check that the rebuild succeeded before rebooting.

To **change logos**, repeat steps 2 and 3. To **revert on Arch**, replace `PREVIOUS_THEME` in `sudo plymouth-set-default-theme -R PREVIOUS_THEME` with the name you saved.

## Disk unlock

Type as soon as the field appears and press **Enter** to submit. The field shows up to 15 dots. Longer passwords still work. Plymouth handles the password and passes the theme a dot count.

The bar starts when Plymouth reports the root filesystem mount. It can pause or disappear before it fills. Shutdown and restart stay black while Segue is active, with prompts and messages still available. [How prompts and progress work](GUIDE.md#disk-prompts)

## Why Segue

The white Lenovo logo at power-on inspired the black background. Apple’s [startup screen](https://support.apple.com/en-us/102535) and [login window](https://support.apple.com/en-us/102633) inspired the steady logo and compact field. We put the bar where you just typed so your eyes can stay in one place.

Use Segue on its own or pair it with [Segue for GRUB](https://github.com/irisblur17/grub-segue) or [Segue for rEFInd](https://github.com/irisblur17/refind-segue).

## Credits

[Artwork and licenses](CREDITS.md) · [MIT license](LICENSE) · [Testing and capture notes](TESTING.md)
