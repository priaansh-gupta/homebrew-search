# Homebrew formula for priaansh-gupta/homebrew-search
class BeastSearch < Formula
  desc "Zero-key, single-binary Rust web search, stealth TLS fetch, crawl, and MCP server"
  homepage "https://github.com/priaansh-gupta/beast-search"
  version "0.5.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-aarch64-apple-darwin.tar.gz"
      sha256 "2a13245a69c4198079b8eb34427d46957b92a8357d205fc151494e1263c3cd04"
    else
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-x86_64-apple-darwin.tar.gz"
      sha256 "cbd69b7f8458d1f33b4de2400824d476be574551086256904a31a9fa556afdc4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7a20537b57b1278a2d2667056cd45c94d5e4167436c7600c0d7df76f36c75f9"
    else
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5bc07789786844b98a9bc243d457ec886ef87b6e499566fddbdd07a32851ac29"
    end
  end

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
