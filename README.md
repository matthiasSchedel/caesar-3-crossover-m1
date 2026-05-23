# Caesar III on Apple Silicon Mac via CrossOver

Run **Caesar III** on an Apple Silicon Mac through **CrossOver 26.1.0** with
cnc-ddraw in the game folder.

This repository documents the retrorts-mac result from 2026-05-23. The tested
install was the Caesar III demo data in a CrossOver bottle; game data is not
included here.

Tested environment:

| Component | Value |
|---|---|
| Mac | Apple Silicon, M-series |
| macOS | 15.6.1 Sequoia |
| Wine wrapper | CrossOver 26.1.0 |
| Bottle | `caesar3-cx` |
| Windows template | Windows XP |
| DirectDraw shim | cnc-ddraw, native-first `ddraw` override |
| Executable | `C:\Games\Caesar3Demo\c3.exe` |

![Caesar III title screen under CrossOver](screenshots/caesar-iii-title-crossover-26.1.0.png)

## Status

| Aspect | State |
|---|---|
| Executable launches | Working |
| Native macOS game window | Working |
| Title screen renders | Working |
| Main menu / gameplay | Not proven |
| Menu interactivity | Not proven |
| Whisky / GPTK 1.1 | Blocked in this test pass |

The orchestrator captured a real `c3.exe` macOS window around 800x628. Strict
main-menu proof was blocked by the active macOS session being at `loginwindow`,
so clicks and keys did not reach the Wine window.

## TL;DR

```sh
brew install --cask crossover

# Put your Caesar III files in the tested bottle layout:
# ~/Library/Application Support/CrossOver/Bottles/caesar3-cx/drive_c/Games/Caesar3Demo/c3.exe

./scripts/build-app.sh
open "$HOME/Applications/Caesar III.app"
```

For autonomous command-line runs on this machine, CrossOver was also copied to
`/tmp/starcraft-crossover-runtime/CrossOver.app` with quarantine removed. The
launcher prefers that known-good runtime when present and falls back to the
normal `/Applications/CrossOver.app`.

## App Launcher

This repo includes a double-click macOS launcher:

```text
app/
|-- Info.plist
`-- launcher.sh
scripts/
`-- build-app.sh
```

Build it locally:

```sh
./scripts/build-app.sh
```

The build script creates `~/Applications/Caesar III.app`, copies the launcher,
tries to extract `icon.icns` from `c3.exe` using `wrestool` / `icotool`, and
ad-hoc signs the bundle.

## Caveats

| Caveat | Current state |
|---|---|
| Game data | Not redistributed; bring your own Caesar III install/demo files. |
| cnc-ddraw | Required for this CrossOver path; launcher sets `WINEDLLOVERRIDES=ddraw=n,b`. |
| Input | Not proven because the test Mac was locked at `loginwindow`. |
| Full game | The recorded run used demo files, not a full retail install. |
| macOS coverage | Only macOS 15.6.1 Sequoia on Apple Silicon was tested. |

## HD / Modern Resolution Path

The CrossOver + cnc-ddraw recipe above stays as v1. For better resolution and a
native macOS path, use the Caesar III engine reimplementations:

| Engine | Best for | Verified upstream status |
|---|---|---|
| Julius | Vanilla-faithful Caesar III with modern display/UI improvements. | Latest `v1.8.0` ships `julius-1.8.0-mac.dmg`; inspected binary is universal `x86_64` + `arm64`. |
| Augustus | More modernized Caesar III with gameplay/QoL changes on top of Julius. | Latest `v4.0.0` ships `augustus-4.0.0-mac.dmg`; inspected binary is universal `x86_64` + `arm64`. |

Both require original Caesar III data. Neither project redistributes game
assets. After installing the `.app`, launch it and point it at the same Caesar
III folder used by the v1 CrossOver recipe, or copy the app into that data
folder.

Useful upstream links:

- Julius: <https://github.com/bvschaik/julius>
- Augustus: <https://github.com/Keriew/augustus>
- Julius latest release: <https://github.com/bvschaik/julius/releases/latest>
- Augustus latest release: <https://github.com/Keriew/augustus/releases/latest>

Automated installer:

```sh
./scripts/hd-setup.sh
```

The script downloads the official macOS DMGs, verifies that the packaged
binaries include `arm64`, and copies `julius.app` / `augustus.app` into
`~/Applications`. It does not copy or modify Caesar III game data.

## License

MIT for scripts and documentation. This repo does not redistribute Caesar III,
CrossOver, cnc-ddraw, or any game assets.
