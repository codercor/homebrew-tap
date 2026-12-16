class Pruf < Formula
  desc "Thin CLI frontend for pruf"
  homepage "https://github.com/codercor/pruf#readme"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/codercor/pruf/releases/download/v0.1.0/pruf-cli-aarch64-apple-darwin.tar.xz"
      sha256 "4ed952681b3823db3b992b657fb44193bd06adbbbe8dbae1ff6d089c2a3f200d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codercor/pruf/releases/download/v0.1.0/pruf-cli-x86_64-apple-darwin.tar.xz"
      sha256 "397b70f02272e42e8f5a4bd30a51407e3f0bba7af203cd62bfa6e60bdc42906b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/codercor/pruf/releases/download/v0.1.0/pruf-cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d02aed20ea93bf5549f40a4246d92c59260bc8290d767045368f704d73cbc520"
    end
    if Hardware::CPU.intel?
      url "https://github.com/codercor/pruf/releases/download/v0.1.0/pruf-cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "04b447e2407048d50e7f5f66e76454d1b2e00125b846a725b5d9dbc467705a42"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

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
      bin.install "pruf"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pruf"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pruf"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pruf"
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
