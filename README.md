# JokesLin Homebrew Tap

Official Homebrew Tap for [JokesLin](https://github.com/JokesLin)'s lightweight native macOS tools & utilities.

## Usage

```bash
brew tap JokesLin/tap
```

### Install QuickBar (macOS Selection AI Toolbar — Universal 2)

```bash
brew install --cask JokesLin/tap/quickbar
```

> Supports both Apple Silicon (`arm64`) and Intel (`x86_64`) on macOS 13+. QuickBar is ad-hoc signed; this Cask automatically clears the quarantine attribute on install. Grant **Accessibility** permission in *System Settings → Privacy & Security → Accessibility* on first launch.

### Install `yousong-audit` CLI (`yousong-cut`)

```bash
brew install JokesLin/tap/yousong-cut
yousong-audit /path/to/video.mp4
```

Automatically installs `ffmpeg` and provides the global `yousong-audit` command for EBU R128 loudness, 2.39:1 letterbox symmetry, VFR, and trailing-flash checks.

### Other Native macOS Tools

- **[micloud-finder](https://github.com/JokesLin/micloud-finder)** — Native macOS Finder File Provider extension for Xiaomi Cloud Drive (installs via `./scripts/install.sh --with-guard` because File Provider extensions require local bundle registration and signing).
- **[apple-music-folder-sync](https://github.com/JokesLin/apple-music-folder-sync)** — Sync local/mounted MP3 folders into Apple Music playlists with automatic cover art repair.

## License

[MIT](LICENSE)
