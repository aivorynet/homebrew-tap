# Homebrew formula for the tap repo aivorynet/homebrew-tap (Formula/aivory-code.rb).
# A formula, not a cask: Homebrew does not set the quarantine flag on formula downloads,
# so Gatekeeper does not block the unsigned binaries.
class AivoryCode < Formula
  desc "War room for coding agents: Claude Code, Codex CLI and Gemini CLI on one screen"
  homepage "https://github.com/aivorynet/aivory-code"
  version "2026.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.3.0/aivory-macos-arm64.tar.gz"
      sha256 "da9eb0bf3742aac3ede567164be0f14879cc1d2199927b52660251588ee626e5"
    end
    on_intel do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.3.0/aivory-macos-x64.tar.gz"
      sha256 "c4ab0c17cdffed6e3a3b9aab4f85fb00cf47ebcdf25b2a3e98a7f46dfc8d75b3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.3.0/aivory-linux-x64.tar.gz"
      sha256 "dec66f49d9c4e67a9881d515a2b25e2e961f6564b0ad205fc41a6b0f0177b0d7"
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
