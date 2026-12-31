# Testing Segue for Plymouth

Run the installer checks without root. Use a disposable guest for the graphical checks. Dummy input exercises Plymouth’s keyboard and rendering paths without unlocking a real encrypted volume.

## Check the installer

From the repository root, run the test, then stage a theme if you want to inspect its files.

```sh
./tests/install.sh
stage=$(mktemp -d)
DESTDIR="$stage" ./install.sh debian
ls "$stage/usr/share/plymouth/themes/segue/"
```

The test uses its own temporary directory. It checks the default installation, all 16 logo choices, switching back to Arch and rejection of invalid names. Only `logo.png` should differ between choices. Packagers can use an absolute staging path such as `DESTDIR="$pkgdir" ./install.sh fedora`.

## Prepare a disposable guest

The [gallery](GALLERY.md) uses the Arch Linux Plymouth package (26.134.222-3), QEMU with OVMF and a temporary initramfs. The guest has no disk or network.

1. Include Plymouth, its `script` plugin, a suitable graphics renderer and fonts in the guest. Copy the staged `usr/share/plymouth/themes/segue/` directory into the same location in the guest.
2. Set `Theme=segue` under `[Daemon]` in the guest’s `/etc/plymouth/plymouthd.conf`. Use `DeviceScale=1` and `ShowDelay=0` to match the captures.
3. Boot with `splash`, a graphical console on `tty1` and a separate serial console. Start with no running Plymouth daemon.

## Test disk unlock and boot

**Run these commands only in the guest’s serial console.** Type dummy characters on the graphical console and press Enter when prompted. The commands discard the replies.

```sh
plymouthd --mode=boot --tty=/dev/tty1 --graphical-boot --ignore-serial-consoles
plymouth show-splash
prompt='Please enter passphrase for disk arch (cryptroot):'
plymouth ask-for-password --prompt="$prompt" >/dev/null
plymouth display-message --text='Unlock failed. Try again.'
plymouth ask-for-password --prompt="$prompt" >/dev/null
plymouth hide-message --text='Unlock failed. Try again.'
plymouth update-root-fs --new-root-dir=/
plymouth update-root-fs --read-write
sleep 4
plymouth ask-question --prompt='Continue boot? [y/N]' >/dev/null
plymouth quit
```

| Action | Expected result |
| --- | --- |
| Wait at the first prompt | The logo stays centered. The field fades in and the caret blinks. |
| Type, then erase all input | The caret becomes visible on input. When empty, the hint returns and the arrow dims. |
| Type more than 15 characters | The field shows 15 dots and the caret stays clear of the arrow. |
| Submit the first reply | The simulated retry shows a message and an empty field. Try a different disk or PIN prompt to check its caption. |
| Signal the root transition | The bar appears. Its leading edge moves right or stays still. |
| Ask a question | The field temporarily replaces the bar and displays the typed reply. |

Repeat in a fresh guest without the password or message commands. The root transition should still bring up the bar.

## Test shutdown and reboot

Start a fresh guest for each mode. Replace `--mode=boot` in the `plymouthd` command with `--mode=shutdown` or `--mode=reboot`. Run each command separately and inspect the screen after each step.

```sh
plymouth show-splash
plymouth display-message --text='Diagnostic test'
plymouth hide-message --text='Diagnostic test'
plymouth quit
```

Expect a black screen, the diagnostic message, then a black screen again before quitting.

## Preview captures

The captures cover 1920 × 1080, 2560 × 1440 and 3840 × 2160. At 4K and `DeviceScale=1` the field measures 384 × 64 px and the track measures 700 × 15 px. Both center near y = 1944. Plymouth uses logical pixels, so physical sizes can vary with scaling.

To reproduce the progress still, start a fresh boot test and submit the dummy password. Before quitting Plymouth, run the following commands in the guest and let the fill settle.

```sh
plymouth change-mode --updates
plymouth system-update --progress=61
```

The update callback uses the same bar renderer as boot progress. This gives a repeatable frame for each logo. The animations combine stills and condense the timing. Use the full frames to judge proportions.

## Rebuild the artwork

The repository includes ready-to-use PNGs. To regenerate them from [the SVG sources](artwork/), install librsvg, fontconfig and Inter, then run `sh render.sh`. To rebuild the [logo sheet](preview/logos.png), use ImageMagick with Inter Medium installed.

```sh
magick montage -background black -fill '#d5d5d5' -font Inter-Medium -pointsize 28 \
    -gravity center -tile 4x -geometry '152x152+86+40' -label arch segue/logo.png \
    -label '%t' logos/*.png -extent 760x760 -strip -depth 8 preview/logos.png
```
