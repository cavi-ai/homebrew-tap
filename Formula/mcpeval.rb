# typed: false
# frozen_string_literal: true

# Archives and their .sha256 files are published at
# https://cavi-ai.xyz/downloads/mcp-eval/v<version>/.
class Mcpeval < Formula
  desc "Privacy-preserving MCP friction capture and deterministic evaluation"
  homepage "https://cavi-ai.xyz/products/mcp-eval/"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://cavi-ai.xyz/downloads/mcp-eval/v#{version}/mcpeval-aarch64-apple-darwin.tar.gz"
      sha256 "d2252ba63da1b434073e8dc205c5d5d13e5261b5e56c5ed39982899700a98f03"
    end
  end

  on_linux do
    on_intel do
      url "https://cavi-ai.xyz/downloads/mcp-eval/v#{version}/mcpeval-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "034f937de8a0a73f2709021405181f23d662e7454e59885fb9440abd80b8e382"
    end
  end

  def install
    bin.install "mcpeval"
    bin.install "mcpeval-demo"
  end

  test do
    assert_match "mcpeval #{version}", shell_output("#{bin}/mcpeval --version")
    assert_predicate bin/"mcpeval-demo", :executable?
  end
end
