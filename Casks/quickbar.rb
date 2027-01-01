cask "quickbar" do
  version "1.2.0"
  sha256 "bd152a3fc56af13253baab12e695bec4ed7bfa8c01133c38c68cf80c007f4a67"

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
