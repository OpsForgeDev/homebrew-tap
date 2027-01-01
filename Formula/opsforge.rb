# Homebrew formula template; scripts/release.sh fills it in. A Homebrew install
# is unprotected mode: the files belong to your user.
class Opsforge < Formula
  desc "Local-first engine: an AI proposes infrastructure changes, you approve"
  homepage "https://github.com/OpsForgeDev/opsforge"
  url "https://github.com/OpsForgeDev/opsforge/releases/download/v0.0.5/opsforge_0.0.5_darwin_arm64.tar.gz"
  sha256 "121031f517477a697e868b52a2e6a9cd28b91d4b9524484f641b0547747cf43b"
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
