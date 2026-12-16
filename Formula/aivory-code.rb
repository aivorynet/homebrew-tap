# Homebrew formula for the tap repo aivorynet/homebrew-tap (Formula/aivory-code.rb).
# A formula, not a cask: Homebrew does not set the quarantine flag on formula downloads,
# so Gatekeeper does not block the unsigned binaries.
class AivoryCode < Formula
  desc "War room for coding agents: Claude Code, Codex CLI and Gemini CLI on one screen"
  homepage "https://github.com/aivorynet/aivory-code"
  version "2026.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.2.3/aivory-macos-arm64.tar.gz"
      sha256 "a59a925de690e9239543d8b8ad64033c8f0cff86bf24d850bdace9bb6478792d"
    end
    on_intel do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.2.3/aivory-macos-x64.tar.gz"
      sha256 "a2f54c10926f2fd57613b00523ecfd721b2979e0f34e2ada076337c640fc1def"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.2.3/aivory-linux-x64.tar.gz"
      sha256 "b111392cef5f8e8b033334596413781860179dee7cf3fb707d1d1ec4af193c66"
    end
  end

  def install
    # The app starts the daemon from its own folder, so both stay side by side.
    libexec.install "aivory", "aivoryd"
    bin.install_symlink libexec/"aivory", libexec/"aivoryd"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aivoryd --version")
  end
end
