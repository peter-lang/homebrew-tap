class Calc < Formula
  desc "Command-line calculator with exact rational arithmetic, physical units, and live currency conversion"
  homepage "https://github.com/peter-lang/calc"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/peter-lang/calc/releases/download/v0.1.0/calc-aarch64-apple-darwin.tar.xz"
      sha256 "f3e1e0d1548dacd01fbc4739b343606c4cecfda863a8f597cb2868553a161224"
    end
    if Hardware::CPU.intel?
      url "https://github.com/peter-lang/calc/releases/download/v0.1.0/calc-x86_64-apple-darwin.tar.xz"
      sha256 "b5d128767434184801d7777fac66223bea6c426695ed1ab1a12674f9afa64991"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/peter-lang/calc/releases/download/v0.1.0/calc-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d34e95162807d6d709f8b9c57dd7e698b32aad6ffae10fa3e62b013d7199fcc7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/peter-lang/calc/releases/download/v0.1.0/calc-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9a26f18de834ee7db2dee7c7622de1d433174c674ddda884d154eed532ed31ab"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
    bin.install "calc" if OS.mac? && Hardware::CPU.arm?
    bin.install "calc" if OS.mac? && Hardware::CPU.intel?
    bin.install "calc" if OS.linux? && Hardware::CPU.arm?
    bin.install "calc" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
