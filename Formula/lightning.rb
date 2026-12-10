class Lightning < Formula
  desc "The Lightning AI command line interface."
  homepage "https://lightning.ai"
  version "2026.12.10"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.10/lightning-cli-aarch64-apple-darwin.tar.xz"
      sha256 "f2eafce415316bdbeaa674a2307e9dedb10504aa6e37a31ff2cfb8e8269b61b5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.10/lightning-cli-x86_64-apple-darwin.tar.xz"
      sha256 "dc3be67e7b78412af6bb5dcf5bfd0eb05bde928f8e88d00aa938ce9aa8642248"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.10/lightning-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "197ea00f78c5dcbb80af60afc3f6ecf6cba9adbcdb35bdd01d82a64fecaa2020"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.10/lightning-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "e0e5419d195c5d2e9ca66fd1e1754a90e875673583ffaa1d309756b6e483b8e6"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "lightning"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "lightning"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "lightning"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "lightning"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lightning --version")
  end
end
