# Homebrew formula for the tap repo aivorynet/homebrew-tap (Formula/aivory-warden.rb).
class AivoryWarden < Formula
  desc "Rotate access tokens on a schedule and use them without handling them"
  homepage "https://github.com/aivorynet/warden"
  version "2026.11.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.2/aivory-warden-aarch64-apple-darwin.tar.gz"
      sha256 "8d7fee51c051a4f3553809ca30646b3f4004e08a534328d538bb91b092a43eb4"
    end
    on_intel do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.2/aivory-warden-x86_64-apple-darwin.tar.gz"
      sha256 "82e5aff7b7cb75bec3187b1a2b92052cdfede773e64a054d6ae265cf909853ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.2/aivory-warden-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f7f2d209709f8db6bdb14bc312cdec51c7ddfe383b7eea576773444143b19810"
    end
    on_intel do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.2/aivory-warden-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4835d6ded9b5f5a2cd13a0a325d116b4e7df42399e02f9aae8ab4865754bdf9d"
    end
  end

  def install
    bin.install "aivory-warden", "awd"
  end

  service do
    run [opt_bin/"aivory-warden", "daemon"]
    keep_alive true
    log_path var/"log/aivory-warden.log"
    error_log_path var/"log/aivory-warden.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aivory-warden --version")
  end
end
