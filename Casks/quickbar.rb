cask "quickbar" do
  version "1.4.0"
  sha256 "cf854e785cb4ba968eaea7c70c73af46aac51077a30458ffddab1535bc6c4fca"

  url "https://github.com/JokesLin/quickbar/releases/download/v#{version}/QuickBar-v#{version}-macOS-universal.zip"
  name "QuickBar"
  desc "Lightweight native Swift/AppKit macOS selection AI toolbar (Universal 2)"
  homepage "https://github.com/JokesLin/quickbar"

  depends_on macos: ">= :ventura"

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
