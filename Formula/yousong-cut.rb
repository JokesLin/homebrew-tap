class YousongCut < Formula
  desc "Zero-dependency FFmpeg video loudness, letterbox & trailing-flash audit CLI"
  homepage "https://github.com/JokesLin/yousong-cut"
  url "https://github.com/JokesLin/yousong-cut/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "556cc9a3b1d491e827dab1662abef67d02915fa208cc03c28bb5adb863bfe1be"
  head "https://github.com/JokesLin/yousong-cut.git", branch: "main"
  license "MIT"

  depends_on "ffmpeg"

  def install
    libexec.install "scripts", "references", "SKILL.md"
    (bin/"yousong-audit").write <<~EOS
      #!/bin/bash
      exec /usr/bin/env python3 "#{libexec}/scripts/audit_video.py" "$@"
    EOS
  end

  test do
    assert_match "yousong-cut", shell_output("#{bin}/yousong-audit --help")
  end
end
