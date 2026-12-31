# Segue for Plymouth · Setup and troubleshooting

[Install](README.md#install) · [Pick a logo](GALLERY.md#logo-picker) · [Test in a guest](TESTING.md)

## Before you reboot

The [installer](install.sh) copies the theme and one logo. Your distribution controls when Plymouth starts and which theme goes into the early boot image (initramfs).

- Verify that your existing Plymouth splash works and the `script` plugin is available. On Arch, check the [Plymouth setup instructions](https://wiki.archlinux.org/title/Plymouth), including the `splash` kernel parameter and the order of the initramfs hooks.
- Record your current theme before enabling Segue. If you already use Segue, save any local customizations before updating. The installer replaces files in `/usr/share/plymouth/themes/segue/`.
- Check that the initramfs rebuild succeeded for the kernel you boot. Keep a known working recovery option, especially if you need a disk password.

## Change the logo or restore a theme

For example, to switch an existing Arch installation of Segue to the Debian swirl, run these commands from the repository root.

```sh
sudo ./install.sh debian
sudo plymouth-set-default-theme -R segue
```

The theme name stays `segue`. The installer replaces `logo.png` with the [selected artwork](GALLERY.md#logo-picker). Use the same steps to update, including the logo name you want to keep. Omitting the name selects Arch.

To revert on Arch, substitute the theme name you recorded for `PREVIOUS_THEME` and check the rebuild output.

```sh
sudo plymouth-set-default-theme -R PREVIOUS_THEME
```

Other distributions may use a different activation command. Follow the same procedure you used to enable your previous theme.

## Disk prompts

**The field is ready immediately.** The caret blinks while idle. The arrow brightens as you type. Press **Enter** to submit or **Backspace** to erase a character. The 15-dot limit keeps the caret clear of the arrow.

Segue shortens the first standard English systemd disk prompt to “Enter Disk Password”. A different disk, a PIN request or a custom prompt keeps its own caption. A retry can show a message above the field.

If you need the first disk name, set `show_disk_name = 1;` in the installed [segue.script](segue/segue.script) and rebuild your initramfs. Reapply the change after installing a new version.

## Boot progress and shutdown

The field and bar share a center line 90% down the screen. The bar waits for Plymouth’s root mount event. This also works on systems that boot without a password. Segue smooths the progress estimate and makes small changes near the start easier to see.

During shutdown or reboot the background stays black. Plymouth can still show messages and questions. Press **Esc** to toggle [Plymouth’s details view](https://man.archlinux.org/man/plymouth.8.en) while it is running and responding to the keyboard. The amount of text depends on your system’s logging settings.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| The old theme or logo appears | Check the selected theme and the installed `logo.png`. Rebuild the initramfs for the kernel you use. |
| No splash appears | Check `splash`, the `script` plugin and your distribution’s initramfs setup. A short boot can finish before Plymouth starts drawing. |
| The logo appears without a bar | The initramfs may omit the root mount event, or the login screen may take over before progress becomes visible. |
| The bar stalls or disappears early | Plymouth estimates progress. The login screen can take over before the estimate reaches 100%. |
| The logo or field looks larger than the screenshots | Compare the boot resolution and Plymouth’s device scale with the [capture settings](TESTING.md#preview-captures). |
| A brief black screen or text appears during handoff | Firmware, the bootloader, graphics drivers and the login manager can each change the display outside Plymouth’s control. |

[View the full-screen captures](GALLERY.md) · [Installer and VM checks](TESTING.md)
