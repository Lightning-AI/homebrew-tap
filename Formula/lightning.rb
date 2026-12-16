class Lightning < Formula
  desc "The Lightning AI command line interface."
  homepage "https://lightning.ai"
  version "2026.12.16"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.16/lightning-cli-aarch64-apple-darwin.tar.xz"
      sha256 "8dc8bf0e049d5e83e3a2db6dd01f7fb27e8513872df07cd89dd2d3dfd45bc49e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.16/lightning-cli-x86_64-apple-darwin.tar.xz"
      sha256 "79d47cad491f8a00049c24445f94589ab3c377731a28b85a230b35bc8a4fb02e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.16/lightning-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "f147369b95fae3653d37c0c419aaa51a91d53f31e1ef0e4df399f3119e474089"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.16/lightning-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "4d0cb1f06d58831355f8805dcbcd3f4ec03c047992b1b04ef2df2f59be293cb6"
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
