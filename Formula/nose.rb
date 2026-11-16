class Nose < Formula
  desc "Detect semantic (Type-4) code clones and refactoring candidates across many languages"
  homepage "https://github.com/corca-ai/nose"
  version "0.22.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.0/nose-cli-aarch64-apple-darwin.tar.xz"
      sha256 "e9f57903f04929130acd0e655bda83b97ed644511dae5e36b367d48b94cac595"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.0/nose-cli-x86_64-apple-darwin.tar.xz"
      sha256 "6ce7326aeab565199c06ba6c30b8c84de1e7d664d89cfe35894ef029ceb3b03a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.0/nose-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0eb5313a363490a9d8f584eef7d433a5271502af10eda12d3205dff7b31b7f44"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.0/nose-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3fa9524c2ff7bc7b71b5a8ce1cd5a20c89d3ee62f9b1060bdcdda1f6313cc8ca"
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
