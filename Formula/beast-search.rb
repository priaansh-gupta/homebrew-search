# Homebrew formula for priaansh-gupta/homebrew-search
class BeastSearch < Formula
  desc "Zero-key, single-binary Rust web search, stealth TLS fetch, crawl, and MCP server"
  homepage "https://github.com/priaansh-gupta/beast-search"
  version "0.5.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-aarch64-apple-darwin.tar.gz"
      sha256 "bb60723966eed4a895d82717b5143f21082f95b3cbfa0cf30daf8549c7093021"
    else
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-x86_64-apple-darwin.tar.gz"
      sha256 "d0ad089908798fe867fd94f748ea190dacb77d4a9f441877f0b77a381979ff72"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "03f5160f72448e546cf6e27ec32b49b1f2c17818d97b77cb5d8617e0f2001483"
    else
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bf253b10c10842df35c521219fd537608a1e4deea0ac4995c17034da3f8fdfc0"
    end
  end

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
