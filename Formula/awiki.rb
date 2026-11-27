class Awiki < Formula
  desc "CLI for exploring and maintaining flat-file Markdown wikis"
  homepage "https://github.com/corca-ai/awiki/blob/main/README.md"
  version "0.7.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/awiki/releases/download/v0.7.1/awiki-aarch64-apple-darwin.tar.xz"
      sha256 "b4f4aabb4ea06c161be25afbcf9c742101829e8457b26ad56395d20668f3f728"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/awiki/releases/download/v0.7.1/awiki-x86_64-apple-darwin.tar.xz"
      sha256 "1077d25785dde3ec0c413cf34bd280ea0e50807c72cc51631cfd7650fb1c95e5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/awiki/releases/download/v0.7.1/awiki-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "97ec10b6888ce18ea60eff6aebc750b72fe99e6b7ed07e716d2e7c6b00352961"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/awiki/releases/download/v0.7.1/awiki-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5d7259e95ed443ea762fea3de980894d207807f6ed995d957820bc9c9ad614ec"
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
