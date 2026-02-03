# Eye Protect – Nix Flake for Healthy Laptop Eyes

A tiny, standalone Nix flake that makes it dead simple to run **blue-light
filtering** (gammastep) and **20-20-20 break reminders** (safeeyes) on any NixOS
(or Nix-enabled) machine — no Home Manager, no system config changes required.

## Features

- **gammastep** – warm screen tint at night (auto or manual location)
- **safeeyes** – enforces short eye breaks + optional exercises
- **brightnessctl** – quick screen brightness control
- One-command start/stop via a friendly wrapper script
- Zero dependencies on Home Manager or NixOS modules

## Quick Start

1. Clone the repo:

2. Make the wrapper executable (only needed once):

   ```bash
   chmod +x eye.sh
   ```

3. Start protection:

   ```bash
   ./eye.sh start
   ```

   → gammastep-indicator and safeeyes launch in the background\
   → tray icons should appear (depending on your DE/WM)

4. Check status:

   ```bash
   ./eye.sh status
   ```

5. Dim the screen (example):

   ```bash
   ./eye.sh brightness set 40%
   ```

6. Stop when done:

   ```bash
   ./eye.sh stop
   ```

## Commands Cheat Sheet

```text
./eye.sh start       # launch both tools
./eye.sh stop        # kill both
./eye.sh status      # check if running
./eye.sh brightness set 50%     # change brightness
./eye.sh brightness get         # show current level
./eye.sh dev         # enter nix develop shell (tools available)
```

## Under the Hood

- `flake.nix` → defines devShell + apps (eye-start, eye-stop)
- `eye.sh` → thin bash wrapper around `nix run .#...`

## Customize

Want different temperatures or location?

Edit the `eye-start` script block inside `flake.nix`:

```nix
gammastep-indicator -l "YOUR_LAT:YOUR_LON" -t DAY_TEMP:NIGHT_TEMP -b 1.0:0.85 &
```

Then rebuild/re-run.

## Why this instead of system services?

I was bored

## Requirements

- Nix installed (with flakes enabled)
- Wayland or X11 desktop with tray support (Hyprland, GNOME, KDE, sway, etc.)

Made with love for eye health in 2026. 👀\
Star if it saves your retinas!
