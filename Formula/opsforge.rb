# Homebrew formula template; scripts/release.sh fills it in. A Homebrew install
# is unprotected mode: the files belong to your user.
class Opsforge < Formula
  desc "Local-first engine: an AI proposes infrastructure changes, you approve"
  homepage "https://github.com/OpsForgeDev/opsforge"
  url "https://github.com/OpsForgeDev/opsforge/releases/download/v0.0.2/opsforge_0.0.2_darwin_arm64.tar.gz"
  sha256 "aac43c685ec5249fdba16b6f2f0a1e6b8e80338834ed26b00fec223798173288"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "opsforge"
    libexec.install "opsforge-helper"
    prefix.install "THIRD_PARTY_NOTICES"
  end

  def caveats
    <<~TEXT
      Homebrew installs run in UNPROTECTED mode: a program running as you can
      replace OpsForge. For the protected install use scripts/install.sh.
      To add the agent to Claude Code and Copilot CLI, run:
        opsforge agent install
    TEXT
  end

  test do
    assert_match "opsforge #{version}", shell_output("#{bin}/opsforge version")
  end
end
