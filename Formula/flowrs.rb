class Flowrs < Formula
  desc "A terminal UI for Apache Airflow: monitor, inspect and manage DAGs, runs, tasks and logs across self-hosted Airflow, MWAA, Cloud Composer and Astronomer"
  homepage "https://github.com/jvanbuel/flowrs"
  version "0.18.11"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.11/flowrs-tui-aarch64-apple-darwin.tar.xz"
      sha256 "d0b7c6435ed567bc22e78fab1c757049b4fe8dcc03870528c21d893be0d919b0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.11/flowrs-tui-x86_64-apple-darwin.tar.xz"
      sha256 "ab5875ffd6bfc64583119b8426d40f8a2afd94b377bf8311484b28d2c17b89b0"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.11/flowrs-tui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "5207bc6a9876b4902f58c8294d0d1553d8b1b27f07cd9915783a53ec10049d0e"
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
