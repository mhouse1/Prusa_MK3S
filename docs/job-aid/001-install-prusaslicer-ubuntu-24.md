# Job Aid 001 — Install PrusaSlicer on Ubuntu 24

| Status   | Date       | Project Version |
|----------|------------|-----------------|
| Draft    | 2026-08-28 | 0.0.1           |

## Purpose

Install PrusaSlicer on Ubuntu 24 using the Flatpak package. This procedure
installs PrusaSlicer for the current user and uses the project installer at
[`source/install-prusaslicer.sh`](../../source/install-prusaslicer.sh).

## Prerequisites

- Ubuntu 24.04 or a compatible Ubuntu 24 release
- An internet connection
- Permission to use `sudo` for installing system packages
- A downloaded PrusaSlicer Flatpak reference file named
  `com.prusa3d.PrusaSlicer.flatpakref`

## Procedure

### 1. Download the Flatpak reference

From the official PrusaSlicer download page, select the Linux Flatpak package
and save the `.flatpakref` file in `~/Downloads`.

Confirm that the file is present:

```bash
ls -l "$HOME/Downloads/com.prusa3d.PrusaSlicer.flatpakref"
```

If the downloaded file has a different name or location, use that full path in
step 2.

### 2. Run the project installer

From the repository root, run:

```bash
bash source/install-prusaslicer.sh "$HOME/Downloads/com.prusa3d.PrusaSlicer.flatpakref"
```

The script will:

1. update the APT package lists;
2. install `flatpak` and the GNOME Flatpak integration;
3. add Flathub if it is not already configured; and
4. install PrusaSlicer for the current user.

Enter the Ubuntu account password when `sudo` requests it. The Flatpak install
may ask for confirmation; answer `y` to continue.

### 3. Launch PrusaSlicer

Start PrusaSlicer from a terminal:

```bash
flatpak run com.prusa3d.PrusaSlicer
```

It should also be available in the desktop application launcher after the
installation completes.

## Verification

Confirm that Flatpak can see the installed application:

```bash
flatpak list --app | grep PrusaSlicer
```

A successful installation lists the application ID
`com.prusa3d.PrusaSlicer`. Launch it once and complete the initial printer
selection wizard before using the print-farm profiles.

## Troubleshooting

### Flatpak reference file not found

Pass the actual downloaded path to the installer:

```bash
bash source/install-prusaslicer.sh "/path/to/com.prusa3d.PrusaSlicer.flatpakref"
```

### Application is not listed after installation

Refresh the per-user application list and retry the launch command:

```bash
flatpak update --user
flatpak run com.prusa3d.PrusaSlicer
```

### Permission prompt or package installation failure

Confirm that the Ubuntu account can run `sudo apt-get update`, then rerun the
installer. Do not run the installer as root; the application is intentionally
installed for the invoking user.
