class Nose < Formula
  desc "Detect semantic (Type-4) code clones and refactoring candidates across many languages"
  homepage "https://github.com/corca-ai/nose"
  version "0.21.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/nose/releases/download/v0.21.1/nose-cli-aarch64-apple-darwin.tar.xz"
      sha256 "1886c85df6514bf73acc8bbb2e5fff28afb235c04ee9836040edefab03b36128"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/nose/releases/download/v0.21.1/nose-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d2834adb58714d5a4729c8957b1127baab7b6e7040f910eb81a9440ff4221cdc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/nose/releases/download/v0.21.1/nose-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ede00e3b6d7d9ae8ba4f705b8a02486079d02882cd67ae76d947971cd09646db"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/nose/releases/download/v0.21.1/nose-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1636eb28f11bace6c80956a1e8ad1e7da1b93f351cd9f509a371daf098142459"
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
      bin.install "nose"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "nose"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "nose"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "nose"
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
