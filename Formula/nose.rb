class Nose < Formula
  desc "Detect semantic (Type-4) code clones and refactoring candidates across many languages"
  homepage "https://github.com/corca-ai/nose"
  version "0.22.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.1/nose-cli-aarch64-apple-darwin.tar.xz"
      sha256 "588c98ff244d8861295b574cf3d4c5a15fa21b05e96ea0befa10777da8a9eed5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.1/nose-cli-x86_64-apple-darwin.tar.xz"
      sha256 "c60420f18ccd5c251ecef981314728e6eb52adb517e0e3ff44a5221d675d4ee7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.1/nose-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f00a23552af512b6a44818fa229a5303e6b09959962a086eaa68ac1a4c2e2eaf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/corca-ai/nose/releases/download/v0.22.1/nose-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bd761ccf5e3ee3b4d00791131f9df87d8def4a97189e5841458f917789687636"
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
