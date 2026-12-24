# Homebrew formula for the tap repo aivorynet/homebrew-tap (Formula/aivory-code.rb).
# A formula, not a cask: Homebrew does not set the quarantine flag on formula downloads,
# so Gatekeeper does not block the unsigned binaries.
class AivoryCode < Formula
  desc "War room for coding agents: Claude Code, Codex CLI and Gemini CLI on one screen"
  homepage "https://github.com/aivorynet/aivory-code"
  version "2026.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.3.1/aivory-macos-arm64.tar.gz"
      sha256 "943981ab3e26458f25e67a06dffdada17b524f3ae5580c7bcc7ebe6afb5ef546"
    end
    on_intel do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.3.1/aivory-macos-x64.tar.gz"
      sha256 "ca89a123c91b6e49c297c264bee3c2edc81cb2baedfbcda45317e2d49b729bba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aivorynet/aivory-code/releases/download/v2026.3.1/aivory-linux-x64.tar.gz"
      sha256 "8ec0dd6cc6a236308cec3fdad22015b294985926599d2c2305310e9eaa6a01f1"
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
