# NotSleep

A lightweight macOS menu bar app that prevents your Mac from sleeping, keeping the screen on and network active.

![Platform](https://img.shields.io/badge/platform-macOS-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![License](https://img.shields.io/badge/License-MIT-green)

## Features

- **Keep Awake**: Prevent Mac from sleeping with a single click
- **Screen Always On**: Display stays awake when you need it
- **Network Active**: Maintain network connections even when idle
- **Menu Bar Only**: Runs silently in the menu bar, no Dock icon
- **Zero Password**: No admin password required to toggle
- **Clean Exit**: Automatically restores system settings on quit

## How It Works

NotSleep uses a combination of:

1. **IOPMAssertion** (Apple's official Power Management API):
   - `PreventUserIdleDisplaySleep` — keeps the display on
   - `PreventUserIdleSystemSleep` — prevents idle sleep
   - `PreventSystemSleep` — prevents system sleep

2. **caffeinate** subprocess:
   - `-d` — prevent display sleep
   - `-s` — prevent system sleep
   - `-i` — prevent idle sleep
   - `-w` — wait for process

This approach requires **no administrator privileges** and automatically cleans up when the app exits.

## Installation

### Option 1: DMG (Recommended)

Download the latest `.dmg` from the [Releases](https://github.com/yuigahamaaa/NotSleep/releases) page:

1. Download `NotSleep.dmg`
2. Open and drag `NotSleep.app` to Applications
3. Launch NotSleep from Applications

### Option 2: Build from Source

```bash
git clone https://github.com/yuigahamaaa/NotSleep.git
cd NotSleep
make
make run
```

## Usage

1. Launch **NotSleep** — it appears in the menu bar (no Dock icon)
2. Click the **moon icon** to see the menu
3. Select **Keep Awake** — icon changes to lightning bolt ⚡
4. Screen stays on, Mac stays awake, network stays active
5. Click **Keep Awake** again to disable, or just **Quit NotSleep**

## Requirements

- macOS 12.0 (Monterey) or later
- Apple Silicon or Intel Mac

## Limitations

- **Clamshell mode** (closed lid): NotSleep cannot override macOS hardware-level sleep when the lid is closed. For true closed-lid operation, use an external display or `sudo pmset -a disablesleep 1` (requires admin password).

## License

MIT License — see [LICENSE](LICENSE) for details.
