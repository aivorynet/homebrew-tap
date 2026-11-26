# Homebrew formula for the tap repo aivorynet/homebrew-tap (Formula/aivory-warden.rb).
class AivoryWarden < Formula
  desc "Rotate access tokens on a schedule and use them without handling them"
  homepage "https://github.com/aivorynet/warden"
  version "2026.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.1/aivory-warden-aarch64-apple-darwin.tar.gz"
      sha256 "37b4ab78f582412297fff2066611a6d6e2ad6055627bb5342946820af8edbdce"
    end
    on_intel do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.1/aivory-warden-x86_64-apple-darwin.tar.gz"
      sha256 "d86d71588ae489ca4c5f02630a97cc19dfa88c006b8c1248daff4def994ac81c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.1/aivory-warden-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff3d8d2a75c62a1e9c31b8f1f6a87ac86b1f3cd8c8cb1473a3a424eb7a379c81"
    end
    on_intel do
      url "https://github.com/aivorynet/warden/releases/download/v2026.11.1/aivory-warden-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cb9d41bfcde8d5fc006edd2e7f675a8d032593fadd64a4c04958840368198150"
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
