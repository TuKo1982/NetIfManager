# NetIfManager

A MUI-based network interface manager for AmigaOS 3.x.

![AmigaOS](https://img.shields.io/badge/AmigaOS-3.x-blue) ![MUI](https://img.shields.io/badge/MUI-3.8+-green) ![GCC](https://img.shields.io/badge/GCC-6.5_m68k--amigaos-orange)

## Overview

NetIfManager provides a graphical interface to manage network interfaces on AmigaOS. It displays available interfaces from `SYS:Storage/NetInterfaces` (stored/inactive) and `DEVS:NetInterfaces` (active), allowing you to easily activate, edit or remove network interfaces.

## Features

- **Dual-panel interface** — stored interfaces on the left, active interfaces on the right
- **Add interface** — copy an interface (and its icon) from storage to DEVS: with a single click or double-click
- **Remove interface** — delete an interface (and its icon) from DEVS:
- **Edit interface** — EditInterface is built in: Edit (or a double-click on the right list) opens its window on the interface (General and Advanced tabs: device, unit, Static IP / DHCP / Auto / Fast Auto, address, netmask, gateway, DNS, domain, buffers, debug, filter, init delay), which also writes `DEVS:Internet/routes` and `DEVS:Internet/name_resolution`; with DHCP it shows the live values from `ShowNetStatus`
- **Device identification** — displays the underlying network device name and version for each selected interface
- **Smart button states** — Delete and Edit buttons are automatically disabled when the active interface list is empty
- **Refresh** — rescan both directories at any time
- **Keyboard shortcuts** — Amiga+R (Refresh), Amiga+Q (Quit), Amiga+? (About)
- **About window** — with author information and a link to the GitHub repository

## Screenshots

<img width="629" height="483" alt="netifmanager" src="https://github.com/user-attachments/assets/2c7279c3-81ef-46a7-95b5-34194dbe6111" />

## Requirements

- AmigaOS 3.0 or later
- MUI 3.8+ (muimaster.library v19)
- A TCP/IP stack with network interfaces in `SYS:Storage/NetInterfaces` and `DEVS:NetInterfaces`

## Building from source

NetIfManager is built with GCC 6.5 (m68k-amigaos) as a cross-compiler.

### Prerequisites

- GCC 6.5 `m68k-amigaos-gcc` ([amiga-gcc](https://github.com/bebbo/amiga-gcc)) with libnix, the NDK and the MUI headers and `libmui`

### Compilation

```
make
```

The provided `Makefile` runs:

```
m68k-amigaos-gcc -O2 -noixemul -m68020 -Wall -Wno-pointer-sign -o NetIfManager NetIfManager.c -lmui -lamiga
```

If the compiler is not in your `PATH`, give its full path: `make CC=/path/to/m68k-amigaos-gcc`.
`make clean` removes the built program.

## Installation

1. Copy `NetIfManager` to a location of your choice (e.g. `SYS:Tools/`)
2. Ensure MUI 3.8+ is installed
3. Run from Shell or Workbench

## Usage

- Select an interface in either list to see its network device and version
- Click **Refresh** or press Amiga+R to rescan both directories
- Click **Add >>** (or double-click in the left list) to copy an interface to `DEVS:NetInterfaces`
- Click **<< Delete** to remove an interface from `DEVS:NetInterfaces`
- Click **Edit** (or double-click in the right list) to edit an active interface; **Save** writes it, **Cancel** closes without saving
- Access **About** from the Project menu

## File structure

| File | Description |
|---|---|
| `NetIfManager.c` | Main source code |
| `Makefile` | Makefile for GCC (`make`) |
| `README.md` | This file |

## Changelog

### v1.5 (17.12.2026)
- In sync with EditInterface 1.3: the built-in editor is EditInterface 1.3's code, and About EditInterface... shows 1.3
- In sync with the UniPrefs NetIfManager module 0.8

### v1.4 (17.12.2026)
- No more output window: the commands run in the background (ShowNetStatus, Version, Copy, OpenURL) have their input and output on NIL:, so double-clicking an interface that is not online no longer opens a window saying ShowNetStatus failed
- The About window shows the program's version; in sync with the UniPrefs NetIfManager module 0.7

### v1.3 (17.12.2026)
- Aligned with the NetIfManager module of UniPrefs (module 0.5): same code for the lists, Add, Delete, Edit and About
- EditInterface built in: Edit opens its window, `C:EditInterface` is no longer needed
- Lines of the interface file, `routes` and `name_resolution` that the editor does not know are kept on Save (EditInterface 1.2 dropped them)
- Long lines are read whole, and a failed write is reported
- New menu item: About EditInterface...
- Built with GCC 6.5 (SAS/C dropped)

### v1.2 (08.02.2026)
- Quit button centered in the window
- Fixed empty first line in both lists (removed unused MUIA_List_Title)

### v1.1 (07.02.2026)
- Added Edit button to edit active interfaces via `C:EditInterface`
- Smart button states: Delete and Edit are disabled when the active list is empty
- Edit is disabled if `C:EditInterface` is not found on the system
- Double-click on right list now opens the editor instead of deleting
- Refresh button moved next to Add in the left panel
- About window with author information and GitHub link

### v1.0 (07.02.2026)
- Initial release
- Dual-panel interface for managing network interfaces
- Add and Delete functionality
- Device name and version display
- .info files filtered from lists

## Author

**Renaud Schweingruber**

- Email: renaud.schweingruber@protonmail.com
- GitHub: [TuKo1982](https://github.com/TuKo1982)

## License

This project is open source. See the [LICENSE](LICENSE) file for details.
