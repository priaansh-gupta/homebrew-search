# Homebrew formula for priaansh-gupta/homebrew-search
class BeastSearch < Formula
  desc "Zero-key, single-binary Rust web search, stealth TLS fetch, crawl, and MCP server"
  homepage "https://github.com/priaansh-gupta/beast-search"
  version "0.4.7"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-aarch64-apple-darwin.tar.gz"
      sha256 "c73b8d3f89d1820335f10db12fe2f9b347a58102995ad412a7e82e5ec57d505e"
    else
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-x86_64-apple-darwin.tar.gz"
      sha256 "2e45e5e6cb76dd528a94c1c8cb65ebc4b8570798fd774b9af31287316272c746"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e3d70666c30c8987ad425efa1b333472a0d96f7c14699f4fa24c8f04c501a436"
    else
      url "https://github.com/priaansh-gupta/beast-search/releases/download/v#{version}/bs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "249a5aac6ef994d7399d245741d47091ecd64c0337271bb5732242d8e809d497"
    end
  end

  def install
    bin.install "bs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bs --version")
  end
end
