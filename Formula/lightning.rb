class Lightning < Formula
  desc "The Lightning AI command line interface."
  homepage "https://lightning.ai"
  version "2026.12.8-rc.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.8-rc.5/lightning-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6f1eafb73cbc107539840fd1c59def839b15d2917e8047d3c12b8d710f38b81d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.8-rc.5/lightning-cli-x86_64-apple-darwin.tar.xz"
      sha256 "0d4fdc6d0853ce74c14505d3882b88d09ee6a95cb007dca164ce57df647e52bb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.8-rc.5/lightning-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6f8449c69e4e731012d87665ed61a5b6847bf4233ff7aac35cadf13698740b0f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/Lightning-AI/sdk/releases/download/v2026.12.8-rc.5/lightning-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "cd69a9ea4e2449601073aa8276a33cc65c4c2b4471946e77583642cc7fdc7dbb"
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
end
