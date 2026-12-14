class Lightning < Formula
  desc "The Lightning AI command line interface."
  homepage "https://lightning.ai"
  version "2026.12.14"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.14/lightning-cli-aarch64-apple-darwin.tar.xz"
      sha256 "fadd9d70bf9ae8ab694a4a0a9d7138120aef78d373655b95836eefd6e70d4b40"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.14/lightning-cli-x86_64-apple-darwin.tar.xz"
      sha256 "4a68964d89ed4fc60906d19abd4782ecf230eb15487dfe8d2616adda327314b9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.14/lightning-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "248703b998b16c2c0356ff42ebf228e99652a28d1d4c36427cdb33692837089b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.14/lightning-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "5e0d27f753402495de51bd65c1d7be294e2602ff872b81fdd3dd945fa14440e5"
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
