# debloat-t585

Removes preinstalled bloatware from a Samsung Galaxy Tab A6 (SM-T585, Android 8.1) over adb. You don't need root.

Packages are removed with `pm uninstall -k --user 0`, which only hides them from the main user. The APKs stay on the system partition, so you can restore everything with this script or with a factory reset.

## Requirements

- `adb` in your `PATH` (Android platform-tools)
- USB debugging enabled on the tablet (Settings → About tablet → Software information → tap *Build number* 7×, then Developer options → USB debugging)
- The computer authorized on the device (accept the prompt when you plug it in)

## Usage

```sh
./debloat-t585.sh dry-run    # list the packages it would touch
./debloat-t585.sh            # remove them
./debloat-t585.sh restore    # reinstall them
```

If several devices are connected, pick one by serial (see `adb devices`):

```sh
ADB_SERIAL=<serial> ./debloat-t585.sh
```

Each package prints the device's response, either `Success` or a failure message. A failure usually means the package isn't installed on that firmware, and you can ignore it.

## What gets removed

- **Third-party preloads:** Skype, Microsoft Office (Excel, Word, PowerPoint, OneNote), OneDrive, Flipboard, Hiya
- **Samsung apps:** Kids Home, Finder, Weather, Memo, Samsung Email, Galaxy Apps store, sticker packs, Story service, Photo Editor, Video, Smart Mirroring, web manual, Smart Switch agent, Samsung Internet, Samsung Cloud, Game Optimizing Service, Beacon manager, Private mode, Secure Folder

To change the list, edit the `PACKAGES` array at the top of the script.

## Notes

- Removing the Galaxy Apps store (`com.sec.android.app.samsungapps`) stops Samsung app updates through that store.
- Removing Samsung Email or Samsung Internet is safe only if you've set other default apps.
- Run at your own risk. If something breaks, run `restore` or factory reset the device.
