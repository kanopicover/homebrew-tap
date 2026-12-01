class Cov < Formula
  desc "Kanopi Covenant CLI"
  homepage "https://kanopi-dev.com"
  version "1.0.12"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.12/cov-aarch64-apple-darwin.tar.xz"
      sha256 "9ce14e715777b513f85425bdec4dbb954c160d1cb0af72c662f8a0baf5986e09"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.12/cov-aarch64-apple-darwin.tar.xz"
      sha256 "9ce14e715777b513f85425bdec4dbb954c160d1cb0af72c662f8a0baf5986e09"
    end
    if Hardware::CPU.intel?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.12/cov-x86_64-apple-darwin.tar.xz"
      sha256 "57bde9c7665b014faff78d828c59bf800f5a441182820928e1905cfbde644b8a"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.12/cov-x86_64-apple-darwin.tar.xz"
      sha256 "57bde9c7665b014faff78d828c59bf800f5a441182820928e1905cfbde644b8a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.12/cov-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "12ace598ed16a8702c3d4ae5d521f114e7b96f4e4a2113fc4447e9d1ae360c66"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.12/cov-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "12ace598ed16a8702c3d4ae5d521f114e7b96f4e4a2113fc4447e9d1ae360c66"
    end
    if Hardware::CPU.intel?
      url "https://downloads.kanopicover.io/cli/cov-v1.0.12/cov-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fcebdebdcbd77a488689c4e607080bb9395ff0d117ac76c4ecd791a7f7db139a"
      mirror "https://github.com/kanopicover/covenant/releases/download/cov-v1.0.12/cov-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fcebdebdcbd77a488689c4e607080bb9395ff0d117ac76c4ecd791a7f7db139a"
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
