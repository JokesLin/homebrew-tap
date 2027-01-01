cask "quickbar" do
  version "1.1.0"
  sha256 "43a3f402422f3a2c3589e6e31f6f8455973b3f2f783e2066458290f8826c0c1d"

  url "https://github.com/JokesLin/quickbar/releases/download/v#{version}/QuickBar-v#{version}-macOS-arm64.zip"
  name "QuickBar"
  desc "Lightweight native Swift/AppKit macOS selection AI toolbar"
  homepage "https://github.com/JokesLin/quickbar"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "QuickBar.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/QuickBar.app"],
                   sudo: false
  end

  zap trash: [
    "~/.config/quickbar",
    "~/Library/LaunchAgents/com.local.quickbar.plist",
    "~/Library/Logs/quickbar.log",
  ]

  caveats <<~EOS
    QuickBar requires Accessibility permission to detect text selections:
      System Settings → Privacy & Security → Accessibility → enable QuickBar.

    Open QuickBar from Applications or Spotlight to configure your AI backend
    (OpenAI-compatible HTTP API or local doubao CLI).
  EOS
end
