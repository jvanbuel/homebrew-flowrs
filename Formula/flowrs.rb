class Flowrs < Formula
  desc "A terminal UI for Apache Airflow: monitor, inspect and manage DAGs, runs, tasks and logs across self-hosted Airflow, MWAA, Cloud Composer and Astronomer"
  homepage "https://github.com/jvanbuel/flowrs"
  version "0.21.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.21.0/flowrs-tui-aarch64-apple-darwin.tar.xz"
      sha256 "c6841f016d78fe1e31f4c0a34ed1c04154b2edcbddc50302a700d0d88febdf05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.21.0/flowrs-tui-x86_64-apple-darwin.tar.xz"
      sha256 "4bd1b00058354344ccb41f7dcbcecbe848b072abd4fdadb1664482bacaf0d170"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.21.0/flowrs-tui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "7565cd35a947cf36ba9a64a9ef68e8f3f2295b82e14d0d5d82ec984680a5dbce"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-apple-darwin":      {},
    "x86_64-pc-windows-gnu":    {},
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
