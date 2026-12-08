# Installing Engineering Studio

**Needs:** Windows 10 or 11, 64-bit, and about 500 MB of disk space. No administrator rights,
no Python and no internet connection are needed after the download.

## New install

1. Open the [latest release](https://github.com/LA3zz/Engineering-Studio-Releases/releases/latest)
   and download `EngineeringStudio-Setup-<version>.exe`.
2. Run it. Windows may say *"Windows protected your PC"*, because the installer is not
   code-signed. Click **More info**, then **Run anyway**.
3. Choose the options you want:
   - a desktop shortcut;
   - *Open with > Engineering Studio* for `.m` files. Double-clicking a `.m` file still opens
     your usual program.
4. Start it from the Start menu. The Start Page lists example scripts to try.

## Checking the download (optional)

Each release has a `.sha256` file. In PowerShell, run:

```powershell
Get-FileHash .\EngineeringStudio-Setup-1.0.0.exe -Algorithm SHA256
```

The hash it prints must match the one in the `.sha256` file.

## Updating

- **Automatic notice:** about once a day the program asks this repository whether a newer
  version exists. Only the version number is read, and nothing about you is sent. If there
  is one, a small bar appears above the editor.
- **Checking yourself:** **Help > Check for Updates > Download and install** at any time. The
  new installer is downloaded and its checksum is checked. The program then restarts on the
  new version, and your settings and scripts are kept.
- **Turning the check off:** **Help > Check for Updates Automatically**.
- **Updating from 0.9.x or 0.8.x:** the same steps work.

## Removing

Use **Settings > Apps > Installed apps > Engineering Studio > Uninstall**. Your scripts are
not deleted.

## Getting help

- Inside the program: **Help > Documentation**, `help name` for any command, and the user
  manual (PDF, in `docs/` and attached to every release).
- Problems: open an issue on this repository. Include the version (Help > About), what you
  ran and the error text.
