class Flowrs < Formula
  desc "A terminal UI for Apache Airflow: monitor, inspect and manage DAGs, runs, tasks and logs across self-hosted Airflow, MWAA, Cloud Composer and Astronomer"
  homepage "https://github.com/jvanbuel/flowrs"
  version "0.18.8"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.8/flowrs-tui-aarch64-apple-darwin.tar.xz"
      sha256 "3445917557d98b4cc23860b3db392d5f45f7d8462f2f51d3e07f98ace71c1b0c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.8/flowrs-tui-x86_64-apple-darwin.tar.xz"
      sha256 "0e77338cf8ae4bbcca3b0cb1cba819fa0012a29cb72b3b3b38b496b89c7a4152"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.18.8/flowrs-tui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "55b633d2ae1a40a8b0a535e98e450ad34a7432a0d7997a1d2a41de8cb880604f"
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
