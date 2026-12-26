# TAS3001 Cheetah Fix

Fixes silent internal speakers in Mac OS X 10.0 "Cheetah" on Macs with the TAS3001 sound chip, such as the iMac G4.

> **Only tested on an iMac G4 15 inch (early 2002, `PowerMac4,2`).** Other Macs have the same chip, but the fix hasn't been tried on them.

Apple never supported 10.0 on the iMac G4. If you get it running anyway, everything may work except the sound: the speakers stay silent. This package fixes that.

## Requirements

- A Mac with the TAS3001 sound chip.
- Mac OS X 10.0.3 with the audio driver `AppleTexasAudio` 1.1f1

This has been tested on one iMac G4 with Mac OS X 10.0.3. The installer checks the driver first. If yours is a different version, it refuses to install and changes nothing.

The installer checks the driver version, not the Mac model. See [Other Macs with the same sound chip](#other-macs-with-the-same-sound-chip) before you try it on anything else.

## Install

1. Download `TAS3001CheetahFix.dmg` from the Releases page and copy it to the Mac.
2. Start up the Mac from Mac OS X 10.0 and open the disk image.
3. Open `TAS3001 Cheetah Fix.pkg`, choose your Mac OS X 10.0 disk and install.
4. **Restart**

The Restart button at the end of the installation did nothing in my test on 10.0.3. The fix is installed anyway, so just use the Apple menu.

## Uninstall

Open `Uninstall TAS3001 Cheetah Fix.pkg` from the same disk image, choose your Mac OS X 10.0 disk and install. Then restart.

It puts Apple's original driver back and removes `/Library/SpeakerFix` and the receipt of the fix. If the backup is missing or damaged, it changes the 4 bytes back instead. In both cases it checks that the result is exactly Apple's original driver..

If you only want the original driver back, you can also type this in Terminal and restart:

```
sudo sh /Library/SpeakerFix/restore.sh
```

## What was wrong

10.0 already includes the right driver for the TAS3001 sound chip, and it loads. But it switches the speaker amplifier the wrong way round for some reason.

The headphone output and the speaker amplifier each have a mute line. On the iMac G4, 1 mutes the headphones, but 0 mutes the speakers. The driver reads both settings, then uses the headphone setting for the speakers too. When it tries to turn the speakers on, it mutes them.

The fix makes `SetActiveOutput()` use the speaker setting. That changes one instruction in four places, so 4 bytes in total:

| File offset | Before | After |
|---|---|---|
| 12139 | `e1` | `e2` |
| 12171 | `e1` | `e2` |
| 12247 | `e1` | `e2` |
| 12295 | `e1` | `e2` |

The driver in Mac OS X 10.1 uses the right setting, but it can't be used in 10.0 because it needs kernel functions that 10.0 doesn't have.

| `AppleTexasAudio` | `cksum` |
|---|---|
| Original 1.1f1 | `443581220 55032` |
| Fixed | `3153956086 55032` |


## Other Macs with the same sound chip

The driver is for the Texas Instruments TAS3001, which Apple calls "tumbler". **The fix has only been tested on `PowerMac4,2`.** These Macs have the same chip:

This list will be updated when there are test reports. If you have tried the fix on another Mac, please open an issue.

| Mac | Model identifier | Fix tested |
|---|---|---|
| iMac G4 15-inch (early 2002) | `PowerMac4,2` | Yes |
| iMac G4 17-inch (2002) | `PowerMac4,5` | No |
| Power Mac G4 Digital Audio (2001) | `PowerMac3,4` | No |
| Power Mac G4 Quicksilver (2001/2002) | `PowerMac3,5` | No |
| PowerBook G4 Titanium, Gigabit Ethernet (late 2001) | `PowerBook3,3` | No |
| iBook G3 (May 2001) | `PowerBook4,1` | No |

The same chip doesn't mean the same problem. The wrong setting only silences the speakers if the headphone and speaker mute lines of that Mac work in opposite ways.

Macs with the later TAS3004 ("snapper") use a different driver that 10.0 doesn't include, so this fix can't help there. Examples are the iBook G3 `PowerBook4,3`, the Power Mac G4 Mirrored Drive Doors, the eMac and the iBook G4.

Sources: [OpenBSD tumbler(4)](https://man.openbsd.org/macppc/tumbler.4), [OpenBSD snapper(4)](https://man.openbsd.org/macppc/snapper.4), [FreeBSD mailing list, 2008](https://lists.freebsd.org/pipermail/freebsd-ppc/2008-October/003226.html), [Debian wiki](https://wiki.debian.org/PowerPC/SoundCards)

## Build the packages

You need PackageMaker from the Mac OS X 10.0 Developer Tools. Copy the folders `package` (the fix) and `uninstall-package` (the uninstaller) to a Mac running 10.0, then:

1. In Terminal, run `sudo sh set-owner.sh` in **both** folders. The packages store the permissions of every folder, and the installer applies them to `/` and `/Library`. If you skip this, both folders lose write access for admin users on every Mac that installs the package.
2. Create one package per folder in PackageMaker:

   | Field | Fix | Uninstaller |
   |---|---|---|
   | Package Title | `TAS3001 Cheetah Fix` | `Uninstall TAS3001 Cheetah Fix` |
   | Package Version | `1.0` | `1.0` |
   | Default Location | `/` | `/` |
   | Package Root Directory | `package/Root` | `uninstall-package/Root` |
   | Package Resources Directory | `package/Resources` | `uninstall-package/Resources` |

3. Turn on **Needs Authorization** and **Requires reboot**. Leave **Include Root Directory** and **Relocatable** off.
4. Save them as `TAS3001 Cheetah Fix.pkg` and `Uninstall TAS3001 Cheetah Fix.pkg`.