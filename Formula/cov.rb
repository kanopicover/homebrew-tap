class Cov < Formula
  desc "Kanopi Covenant CLI"
  homepage "https://kanopi-dev.com"
  version "1.0.13"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.13/cov-aarch64-apple-darwin.tar.xz"
      sha256 "c3b315fcb49210b4699bc4ea74744f537048a078fecc9cd29fe3ff19e156fdc6"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.13/cov-aarch64-apple-darwin.tar.xz"
      sha256 "c3b315fcb49210b4699bc4ea74744f537048a078fecc9cd29fe3ff19e156fdc6"
    end
    if Hardware::CPU.intel?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.13/cov-x86_64-apple-darwin.tar.xz"
      sha256 "f328489f81ae4e21d83fdbcea4927155e07b7bb16d2b249fb69a87f3cc13074d"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.13/cov-x86_64-apple-darwin.tar.xz"
      sha256 "f328489f81ae4e21d83fdbcea4927155e07b7bb16d2b249fb69a87f3cc13074d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.13/cov-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8cb8052d8281416a6274c0ac6ec9e004a3dd4eb689661c3cbbbcd5205d78e379"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.13/cov-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8cb8052d8281416a6274c0ac6ec9e004a3dd4eb689661c3cbbbcd5205d78e379"
    end
    if Hardware::CPU.intel?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.13/cov-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7dde2bf6c919b8307e599b74bdd10f8bff43cb79c4d160e478fdc02b96188048"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.13/cov-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7dde2bf6c919b8307e599b74bdd10f8bff43cb79c4d160e478fdc02b96188048"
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
