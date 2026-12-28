# Segue

A monochrome [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/) theme for Arch Linux. The white Arch mark stays still as the disk password field gives way to a progress bar. Use it on its own or pair it with [Segue for GRUB](https://github.com/irisblur17/grub-segue) or [Segue for rEFInd](https://github.com/irisblur17/refind-segue).

![Segue in Plymouth, from the Arch mark through disk unlock to boot progress](preview/segue.gif)

[Download ZIP](https://github.com/irisblur17/plymouth-segue/archive/refs/heads/main.zip) · [Install](#install) · [4K screenshots](#disk-unlock) · [Why Segue](#why-segue) · [Credits](#credits)

## Disk unlock

The password field and progress bar share the same center line, 10% of the screen height from the bottom. Select a detail to open the full 3840 × 2160 frame.

| Waiting for input | Typing | Starting Linux |
| :---: | :---: | :---: |
| [![Password field](preview/field.png)](preview/unlock.png) | [![Password dots and arrow](preview/entry.png)](preview/typing.png) | [![Boot progress](preview/bar.png)](preview/progress.png) |

- **Press Enter to submit.** The compact field accepts input as soon as it appears. The caret blinks softly and the arrow brightens as you type. Plymouth handles the password and gives Segue a dot count. The field displays up to 15 dots without limiting input.
- **Retries and extra prompts.** Segue shortens the first standard English systemd disk prompt to “Enter Disk Password”. Other disks, PIN requests and custom prompts keep their own text. Set `show_disk_name = 1;` in [segue.script](segue/segue.script) to keep the first disk name too.
- **Boot progress.** The bar starts when Plymouth reports the root filesystem transition, including on systems without a password prompt. The fill has a flat leading edge and the track has rounded ends. Segue smooths Plymouth’s estimate and gives small early changes more space. It can pause or finish quickly. If the initramfs sends no root event, the logo stays on screen until handoff.

The screenshots come from Plymouth 26.134.222 running in a diskless QEMU guest at 4K with 1× scaling. The animation condenses captured frames from a simulated unlock. The theme ends when Plymouth exits. Your login screen and wallpaper stay yours.

## Install

These instructions assume [Plymouth is already working on Arch Linux](https://wiki.archlinux.org/title/Plymouth) with mkinitcpio and the `script` plugin. On encrypted systems, verify that you can unlock with the existing theme first. Keep a working boot entry or rescue medium available.

1. Download the ZIP above and open the extracted folder, or clone the repository.

   ```sh
   git clone https://github.com/irisblur17/plymouth-segue.git
   cd plymouth-segue
   ```

2. Note the current theme name for rollback, then install the files. The PNGs are ready to use.

   ```sh
   plymouth-set-default-theme
   sudo install -d /usr/share/plymouth/themes/segue
   sudo install -m 0644 segue/* /usr/share/plymouth/themes/segue/
   ```

3. Select Segue and rebuild the initramfs. Check the build output before rebooting.

   ```sh
   sudo plymouth-set-default-theme -R segue
   ```

To update the theme or apply a local edit, repeat steps 2 and 3. The theme does not configure encryption, kernel arguments or boot entries.

### Restore the previous theme

Replace `PREVIOUS_THEME` with the name you saved. Run `plymouth-set-default-theme --list` to see installed themes.

```sh
sudo plymouth-set-default-theme -R PREVIOUS_THEME
```

## Why Segue

Segue started with a white Lenovo logo on a black screen. We wanted to carry that quiet, solid feel from power-on through [the boot picker](https://github.com/irisblur17/grub-segue) and disk unlock, all the way to the login screen.

Apple’s [Mac startup screen](https://support.apple.com/en-us/102535) inspired the fixed logo and the single progress bar beneath it. The [Mac login window](https://support.apple.com/en-us/102633) informed the password field. In Segue, the bar appears right where you typed your password, so your eyes can stay in one place.

## Credits

The original script and artwork are [MIT licensed](LICENSE). The [Arch Linux mark](https://archlinux.org/art/) is rendered in white using the same path as the rEFInd theme. Arch Linux and its logo are trademarks of the Arch Linux project and remain subject to its [trademark policy](https://terms.archlinux.org/docs/trademark-policy/). Segue is an independent community theme, unaffiliated with Apple, Lenovo or the Arch Linux project.

The password hint uses [Inter](https://rsms.me/inter/) by Rasmus Andersson. The forward arrow comes from Google’s [Material Symbols Rounded](https://fonts.google.com/icons?selected=Material+Symbols+Rounded:arrow_forward), scaled and recolored under the [Apache License 2.0](licenses/Material-Symbols-Apache-2.0.txt).

To regenerate the PNGs from [the SVG sources](artwork/), install librsvg, fontconfig and Inter, then run `sh render.sh`. See [testing notes](TESTING.md) for the boot checks.
