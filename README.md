# JokesLin Homebrew Tap

Official Homebrew Tap for [JokesLin](https://github.com/JokesLin)'s lightweight native macOS tools & utilities.

## Usage

```bash
brew tap JokesLin/tap
```

### Install QuickBar (macOS Selection AI Toolbar)

```bash
brew install --cask JokesLin/tap/quickbar
```

> QuickBar is ad-hoc signed; this Cask automatically clears the quarantine attribute on install. Grant **Accessibility** permission in *System Settings → Privacy & Security → Accessibility* on first launch.

### Other Native macOS Tools

- **[micloud-finder](https://github.com/JokesLin/micloud-finder)** — Native macOS Finder File Provider extension for Xiaomi Cloud Drive (installs via `./scripts/install.sh --with-guard` because File Provider extensions require local bundle registration and signing).
- **[apple-music-folder-sync](https://github.com/JokesLin/apple-music-folder-sync)** — Sync local/mounted MP3 folders into Apple Music playlists with automatic cover art repair.
- **[yousong-cut](https://github.com/JokesLin/yousong-cut)** — Zero-dependency FFmpeg video audit CLI & AI Agent skill.

## License

[MIT](LICENSE)
