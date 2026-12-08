# Engineering Studio: releases

An offline, MATLAB-style desktop environment for engineering students on Windows: write `.m`
scripts, run them with F5, and get MATLAB-like output, figures and engineering tools, with no
licence server and no internet connection needed.

This repository holds the **installers, release notes, the user manual and the example
scripts**. Download the newest installer from the
[Releases page](https://github.com/LA3zz/Engineering-Studio-Releases/releases).

> Engineering Studio is not affiliated with or endorsed by The MathWorks, Inc.
> MATLAB is a trademark of The MathWorks, Inc.

## Installing

1. Download `EngineeringStudio-Setup-<version>.exe` from the latest release.
2. Run it. It installs for your Windows user only (no administrator rights needed) and adds
   a Start menu entry and, if you like, a desktop shortcut.
3. Installed copies check this repository about once a day and offer one-click updates
   (Help > Check for Updates). The download is checked against its SHA-256 checksum before
   it runs.

To check a download by hand, compare it with the `.sha256` file attached to the release:

```powershell
Get-FileHash .\EngineeringStudio-Setup-1.0.0.exe -Algorithm SHA256
```

## What is in this repository

| Folder | Contents |
|---|---|
| `release-notes/` | Detailed technical notes for every release |
| `examples/` | Example and test scripts (`.m`), simulation, CAD and machine models (`.esmodel`, `.escad`, ...) and sample data; `full_feature_test.m` exercises every feature; `examples/quick/` has 35 short PASS/FAIL tests, one per area |
| `docs/` | The user manual (PDF) and images |
| [FEATURES.md](FEATURES.md) | Everything the program can do |
| [INSTALL.md](INSTALL.md) | Installing, updating and removing |

The example scripts also open from the Start Page inside the program.

## Reporting a problem

Open an issue on this repository with the version (Help > About), what you ran and the error
text. Help > Open Crash Log Folder shows the crash logs to attach.
