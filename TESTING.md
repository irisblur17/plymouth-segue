# Testing Segue

The previews use the Arch Linux Plymouth package (26.134.222-3), the script plugin, QEMU with OVMF, and a temporary initramfs. The guest has no disk or network. Use a synthetic password request and a simulated root transition to test boot behavior. This exercises the renderer and keyboard path without performing a real LUKS unlock.

## Reproduce the sequence

Run these commands **only in a disposable guest initramfs** with Segue selected in the guest's `plymouthd.conf`, a graphical console, the `splash` kernel parameter, and no running Plymouth daemon. Use a separate serial console to issue the commands. Enter dummy characters on the graphical console. The password responses go to `/dev/null`.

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

## Checks

- The white mark stays centered. The first prompt fades in at 90% of screen height.
- Type a few characters and backspace to zero. The dots disappear, the arrow dims and the hint returns. Check that the caret blinks while idle and becomes visible again on input. More than 15 characters leave the cursor clear of the arrow.
- The retry shows the message with an empty field. A different disk prompt or PIN prompt displays its own caption.
- The bar appears only after the root transition. Its flat edge moves right and never retreats. A question temporarily replaces it and shows the typed reply.
- Repeat without the password requests or messages. Boot progress should still appear.

## Preview captures

We checked the splash at 1920 × 1080, 2560 × 1440 and 3840 × 2160. The README screenshots use 3840 × 2160 with `DeviceScale=1`. The field measures 384 × 64 and the track measures 700 × 15. Both center on y ≈ 1944. Plymouth uses logical pixels, so physical dimensions can vary with scaling.

For repeatable progress frames, we submitted dummy input and ran the following commands in the guest before quitting Plymouth. The update callback uses the same bar renderer as boot progress. The GIF condenses the captured frames. Its timing does not measure boot speed.

```sh
plymouth change-mode --updates
plymouth system-update --progress=61
```
