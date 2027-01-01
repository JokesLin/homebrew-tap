class YousongCut < Formula
  desc "Zero-dependency FFmpeg video loudness, letterbox & trailing-flash audit CLI"
  homepage "https://github.com/JokesLin/yousong-cut"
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
