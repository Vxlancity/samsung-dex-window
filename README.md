<div align="center">

# 🖥️ Samsung DeX · Window on Windows

**Samsung DeX in a window on your PC, over a plain USB cable. A second screen, not a mirror of the phone.**

Made by [Vxlancity](https://github.com/Vxlancity).

[![Device](https://img.shields.io/badge/device-Galaxy%20S23%20Ultra-2ea44f)](#-tested-on)
[![One UI](https://img.shields.io/badge/one%20ui-8%20%2F%20android%2016-1f6feb)](#-requirements)
[![scrcpy](https://img.shields.io/badge/scrcpy-5.1-8957e5)](https://github.com/Genymobile/scrcpy)
[![Status](https://img.shields.io/badge/status-working-2ea44f)](#-limits)

[What it does](#-what-it-does) · [Install](#-install) · [Use](#-use) · [How it works](#-how-it-works) · [Credits](#-credits) · [Limits](#-limits) · [Help](#-help)

</div>

> [!IMPORTANT]
> Samsung stopped **DeX for PC** with One UI 7, so there is no official way to put DeX on a Windows PC any more.
> Starting with **One UI 8**, DeX renders on a **virtual display** instead of only on HDMI. This tool creates that
> display with scrcpy and starts DeX on it. Nothing is patched, nothing is rooted.

> [!NOTE]
> The phone needs **One UI 8 or newer**. On One UI 7 and older DeX cannot render on a virtual display, and this
> tool has nothing to start.

## 📦 What it does

| Step | Action |
|:--:|---|
| 1 | **Checks the phone.** Starts the adb server and looks for a device. If an old adb server is in the way, it restarts the server and tries again. |
| 2 | **Creates a screen.** Starts scrcpy with `--new-display`. That makes a virtual display of 1920x1080 (or the size you pass) and streams it into a window. |
| 3 | **Starts DeX there.** Reads the display number from the scrcpy log and runs `am start --display <n>` on the DeX home, `com.sec.android.app.launcher/com.honeyspace.dexservice.SecondaryLauncher`. |
| 4 | **Leaves your phone alone.** DeX runs on its own screen, so the phone keeps its normal screen and apps. |
| 5 | **Cleans up.** Closing the window ends DeX. `dex.cmd stop` does the same from the command line. |

## ⚡ Install

1. Download this repo (green **Code** button, then **Download ZIP**) and unpack it.
2. Run `setup.cmd`. It downloads **scrcpy 5.1** into `tools\` with curl and unpacks it with tar.
3. Run `dex.cmd`. That is all.

<details>
<summary>Manual install (no setup.cmd)</summary>

1. Download `scrcpy-win64-v5.1.zip` from [scrcpy releases](https://github.com/Genymobile/scrcpy/releases/latest).
2. Unpack it into `tools\` so that `tools\scrcpy-win64-v5.1\scrcpy.exe` exists. The name of the folder must match.
3. Run `dex.cmd`.

scrcpy ships its own `adb.exe`, so you do not need the Android platform tools separately.

</details>

## 🎮 Use

| Command | What it does |
|---|---|
| `dex.cmd` | Start DeX in a window, 1920x1080 |
| `dex.cmd 2560x1440/200` | Start with your own resolution and DPI |
| `dex.cmd stop` | Close the window and end DeX |
| `dex.cmd status` | Show the device and whether DeX is running |

DeX opens in a window titled **DeX**. Keep the phone unlocked while it runs. Press the phone's power button and it
locks, and DeX can go black. Move the mouse in the window to wake it.

## 🔧 How it works

| Part | Job |
|---|---|
| `dex.cmd` | Batch file. Checks the device, takes the resolution argument, starts the PowerShell script. |
| `dex-start.ps1` | Starts scrcpy with a new display, reads the display id from the scrcpy log, then starts the DeX home on that display. |
| `setup.cmd` | Downloads scrcpy into `tools\`. |
| scrcpy 5.1 | Creates the virtual display and streams it. All the heavy work is here. |

The old DeX launcher package `com.sec.android.app.desktoplauncher` no longer exists on One UI 8. The DeX home now
lives in the Samsung launcher as `SecondaryLauncher`, with the category `SECONDARY_HOME`. That is the activity this
tool starts.

## ⚙️ Requirements

- Windows 10 or 11.
- A Samsung phone with **One UI 8 or newer** (Android 16).
- A USB **data** cable, not a charge-only cable.
- **USB debugging** on: Settings → About phone → Software information → tap **Build number** 7 times, then
  Settings → Developer options → USB debugging. Confirm the "Allow USB debugging?" prompt on the phone once.

## ⚠️ Limits

- **One UI 8 or newer only.** Older versions have no virtual-display DeX.
- **USB debugging must stay on**, and some banking and streaming apps refuse to run with it. Protected content
  also shows black in the window.
- **One window at a time.** Starting `dex.cmd` again closes the old window first.
- **Tested on one device**: Galaxy S23 Ultra (SM-S918B), Android 16 / One UI 8, Windows 10 (26300). Other One UI 8
  phones should work, but are not tested.
- If the window stays black: close it, run `dex.cmd stop`, then `dex.cmd` again. The phone also clears old,
  empty second screens after a restart.

## 🧾 Credits

| Part | Who | License |
|---|---|---|
| scrcpy 5.1 | [Genymobile](https://github.com/Genymobile/scrcpy) | Apache-2.0 |
| adb | Google, part of the Android platform tools, ships with scrcpy | Apache-2.0 |
| The idea of DeX on a virtual display | reported by Android Authority and others after One UI 8 | - |
| This tool | [Vxlancity](https://github.com/Vxlancity) | - |

## 💬 Help

Something does not start, or the window stays black → open an issue in this repo. Please add the output of
`dex.cmd status` and the log at `%TEMP%\dex-scrcpy-out.txt`.

<div align="center">
<sub>Unofficial tool. Not made by Samsung. Samsung DeX is a trademark of Samsung Electronics.</sub>

</div>
