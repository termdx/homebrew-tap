class Codrop < Formula
  desc "Codrop live-sync daemon: watch a folder and sync changes to peers over iroh."
  homepage "https://github.com/termdx/Codrop"
  version "0.2.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/termdx/Codrop/releases/download/v0.2.1/codrop-aarch64-apple-darwin.tar.xz"
      sha256 "a52cb73f00958308d438095a190cbc4b5be0d19966805f3cb0f105dfc258a867"
    end
    if Hardware::CPU.intel?
      url "https://github.com/termdx/Codrop/releases/download/v0.2.1/codrop-x86_64-apple-darwin.tar.xz"
      sha256 "ef183b3d0f7a2131d6735dab9d487216468f6b4b9a23e1f20a8d044d58532113"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/termdx/Codrop/releases/download/v0.2.1/codrop-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "8f5a8354ddae6480c216fcde0c4db70cbacd3e8bf3e6dafb63713c97eb6c15e1"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
  }.freeze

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
