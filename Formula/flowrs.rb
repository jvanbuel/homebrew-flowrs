class Flowrs < Formula
  desc "A terminal UI for Apache Airflow: monitor, inspect and manage DAGs, runs, tasks and logs across self-hosted Airflow, MWAA, Cloud Composer and Astronomer"
  homepage "https://github.com/jvanbuel/flowrs"
  version "0.18.9"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.9/flowrs-tui-aarch64-apple-darwin.tar.xz"
      sha256 "583b852536a679d974dc215473ed52eb29d3482d7a1dabb3e6e416d0c750ce72"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.9/flowrs-tui-x86_64-apple-darwin.tar.xz"
      sha256 "a56aa7ecc386add7f19e8336aff879e657f4a21a3ec700129823810ca85d51b2"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.9/flowrs-tui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "ed82dafe63d35ad65926a912f76089610503703f3fa79338eaa2c30acbc8c86c"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-unknown-linux-gnu": {},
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
      bin.install "flowrs"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "flowrs"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "flowrs"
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
