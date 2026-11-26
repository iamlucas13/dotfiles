# Dotfiles

Personal configuration files for my development environment.

This repository contains configuration for:

- tmux
- Alacritty
- GoXLR (GoXLR Utility profiles, FX presets, fader icons)

The configurations are managed using **GNU Stow** to create symbolic links from this repository to the expected locations in the system.

## Requirements

Install the required dependency:

```bash
sudo apt install stow
```

Install config

```bash
./install.sh
```

## GoXLR

The `goxlr/` folder holds my [GoXLR Utility](https://github.com/GoXLR-on-Linux/goxlr-utility) setup. It is copied, not stowed, because the daemon rewrites its files in place.

- `profiles/`: `Default` (Mic / Spotify / Discord / PC faders), `Sleep` (lights off), `MSFS`
- `mic-profiles/`: `RODE PodMic` (noise gate at -36 dB)
- `presets/`: FX presets Pilote, Radio, Demon, Ecureuil, Cathedrale, Star
- `icons/`: Spotify, Discord and PC scribble icons

Restore (with `goxlr-daemon` running):

```bash
./goxlr/install.sh
```

It also sets the GoXLR to load the `Sleep` colours on shutdown or suspend, and the `Default` colours on wake.

In Discord, use `GoXLR Chat Mic` as input and turn off Advanced Voice Activity, Automatic Gain Control and Echo Cancellation, otherwise voice effects get filtered out.
