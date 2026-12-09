class Codrop < Formula
  desc "Codrop live-sync daemon: watch a folder and sync changes to peers over iroh."
  homepage "https://github.com/termdx/Codrop"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/termdx/Codrop/releases/download/v0.2.0/codrop-aarch64-apple-darwin.tar.xz"
      sha256 "9ed4e5c1a7657138485d59983194e8aed8bb83e6c27a559a26209c316edca9f8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/termdx/Codrop/releases/download/v0.2.0/codrop-x86_64-apple-darwin.tar.xz"
      sha256 "216fc8e674d3d8beeddb32669637c5c2534fdbec57bc6e136f837d5ac95351ce"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/termdx/Codrop/releases/download/v0.2.0/codrop-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2442d44ab97bf3075f1bfb1f987bc1c78f55d3b2299cdf2e8e6663f5210efcc8"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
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
      bin.install "codrop"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "codrop"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "codrop"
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
