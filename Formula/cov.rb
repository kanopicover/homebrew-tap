class Cov < Formula
  desc "Kanopi Covenant CLI"
  homepage "https://kanopi-dev.com"
  version "1.0.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.11/cov-aarch64-apple-darwin.tar.xz"
      sha256 "081dffdfc99562d0d4082a71952fe560b6f4b37a3f4bff5d55c982802550d111"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.11/cov-aarch64-apple-darwin.tar.xz"
      sha256 "081dffdfc99562d0d4082a71952fe560b6f4b37a3f4bff5d55c982802550d111"
    end
    if Hardware::CPU.intel?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.11/cov-x86_64-apple-darwin.tar.xz"
      sha256 "de920739fb96554055e8cd5ee5839a03c147be8bcc2644b9564fa9a0d5352543"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.11/cov-x86_64-apple-darwin.tar.xz"
      sha256 "de920739fb96554055e8cd5ee5839a03c147be8bcc2644b9564fa9a0d5352543"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.11/cov-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff401a232d779cba479255264a116c73cdb2412842bcf282e410317fe1beac7b"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.11/cov-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff401a232d779cba479255264a116c73cdb2412842bcf282e410317fe1beac7b"
    end
    if Hardware::CPU.intel?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.11/cov-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e12da5538028135043fa30a4058025095c514d24c3a028985e9cb785f02fca20"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.11/cov-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e12da5538028135043fa30a4058025095c514d24c3a028985e9cb785f02fca20"
    end
  end
  license "UNLICENSED"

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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "cov"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cov"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cov"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cov"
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
