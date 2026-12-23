class Lightning < Formula
  desc "The Lightning AI command line interface."
  homepage "https://lightning.ai"
  version "2026.12.23"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.23/lightning-cli-aarch64-apple-darwin.tar.xz"
      sha256 "95d74632ad346add0f5c470d3508e246ac9c0d4aa2e2c7606f2a1a9b60e3fb09"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.23/lightning-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ee50cf66c784b078af1d282fcab3b2910a864ae6472f35785ad2d32b3a44293b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.23/lightning-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "77dce6707c5fbd4ca870f7bd3b9c5d7f84cc9d7ffdc484feac98fef6cb1cffe8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.23/lightning-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "850db67879b51ad7ed262ea147e45c5fb0f4731492829726aca3f756acf80d52"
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
