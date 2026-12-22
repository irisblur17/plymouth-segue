# Testing Segue

The previews use the Arch Linux Plymouth package (26.134.222-3), the script plugin, QEMU with OVMF, and a temporary initramfs. The guest has no disk or network. Plymouth receives synthetic password requests and a root transition. This exercises the renderer and keyboard path without performing a real LUKS unlock.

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
- Type a few characters and backspace to zero. Dots and the arrow disappear and the hint returns. More than 15 characters leave the cursor clear of the arrow.
- The retry shows the message with an empty field. A different disk prompt or PIN prompt displays its own caption.
- The bar appears only after the root transition. Its fill moves right and never retreats. A question temporarily replaces it and shows the typed reply.
- Repeat without the password requests or messages. Boot progress should still appear.

For the README captures, the guest used 3840 × 2160 and `DeviceScale=1`. The field measures 538 × 98 and the track measures 700 × 15. Both center on y ≈ 1944. The boot tests also covered 1920 × 1080, 2560 × 1440 and automatic scaling at 4K. Plymouth works in logical pixels, so the exact physical dimensions can vary with scaling.
