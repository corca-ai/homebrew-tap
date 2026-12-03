class Awiki < Formula
  desc "CLI for exploring and maintaining flat-file Markdown wikis"
  homepage "https://github.com/corca-ai/awiki/blob/main/README.md"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/awiki/releases/download/v0.8.0/awiki-aarch64-apple-darwin.tar.xz"
      sha256 "287b292d12db0cbd11b50f25f7e38459cfb401fe0dd1708f1b29c67b1ded6cb5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/awiki/releases/download/v0.8.0/awiki-x86_64-apple-darwin.tar.xz"
      sha256 "cb356d88955b131f11a8912a9ce105b569f2660acb17c7e34ab8c9ac0ba0391c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/awiki/releases/download/v0.8.0/awiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d47d6513f6f67312452d89e4d9d11d334d1453e0b24202141ff7790fa4675222"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/awiki/releases/download/v0.8.0/awiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "be4ca7a9ae4a2d5db721c8be01f388d0f7a667c593ff26c6a7dae025deb542e5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "awiki"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "awiki"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "awiki"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "awiki"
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
