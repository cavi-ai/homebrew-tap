# typed: false
# frozen_string_literal: true

# Homebrew formula for bobby-browser release archives on cavi-ai.xyz.
#
#   brew tap cavi-ai/tap https://cavi-ai.xyz/git/homebrew-tap.git
#   brew install cavi-ai/tap/bobby-browser
#
# Homebrew rejects a formula outside a tap, so there is no
# `brew install --formula ./Formula/...` path.
#
# Every release: bump `version` and replace each sha256 with the digest
# published beside its archive:
#   curl -fsSL "https://cavi-ai.xyz/downloads/bobby-browser/v$VERSION/bobby-browser-$VERSION-<platform>.tar.gz.sha256"
class BobbyBrowser < Formula
  desc "Bobby Browser automation runtime (bobby + MCP/ACP gateways)"
  homepage "https://cavi-ai.xyz/runtimes/bobby-browser/"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://cavi-ai.xyz/downloads/bobby-browser/v#{version}/bobby-browser-#{version}-macos-arm64.tar.gz"
      sha256 "5c82885aa932754b00643ad23ce636c5d954c4eb45f7562fba8e1c5754e633f0"
    end
  end

  on_linux do
    on_intel do
      url "https://cavi-ai.xyz/downloads/bobby-browser/v#{version}/bobby-browser-#{version}-linux-x64.tar.gz"
      sha256 "10ed5623a9151c31ee17c5e426e783c983860ded1355310b3c4b85069b575898"
    end
  end

  def install
    bin.install "bobby"
    bin.install "mcp-gateway" if File.exist?("mcp-gateway")
    bin.install "acp-gateway" if File.exist?("acp-gateway")
    (share/"bobby-browser/scripts").install "scripts/vision-mlx"
    (share/"bobby-browser").install "firefox-companion" if File.exist?("firefox-companion")
  end

  test do
    assert_match "bobby", shell_output("#{bin}/bobby --help")
  end
end
