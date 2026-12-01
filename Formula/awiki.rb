class Awiki < Formula
  desc "CLI for exploring and maintaining flat-file Markdown wikis"
  homepage "https://github.com/corca-ai/awiki/blob/main/README.md"
  version "0.7.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/awiki/releases/download/awiki-v0.7.1/awiki-aarch64-apple-darwin.tar.xz"
      sha256 "9f2f6a6108d20e2a4a1a99bb811b21f3b6066063b842c70ad84d24fee6361187"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/awiki/releases/download/awiki-v0.7.1/awiki-x86_64-apple-darwin.tar.xz"
      sha256 "0356fda534d0032735e4a0f75082960439778b3afc72243b03c432e6de04768f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/awiki/releases/download/awiki-v0.7.1/awiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ac1ec5b152e13b802f6cb0bf269d32c5932515a3e42e352914b5845feb698bca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/awiki/releases/download/awiki-v0.7.1/awiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cf00b83cd2362dbcf37483a7bc4fd87847423130ebe0d296079455d4671163fd"
    end
  end
  license "MIT"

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
