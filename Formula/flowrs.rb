class Flowrs < Formula
  desc "A terminal UI for Apache Airflow: monitor, inspect and manage DAGs, runs, tasks and logs across self-hosted Airflow, MWAA, Cloud Composer and Astronomer"
  homepage "https://github.com/jvanbuel/flowrs"
  version "0.19.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.19.0/flowrs-tui-aarch64-apple-darwin.tar.xz"
      sha256 "6a326feb3e63ddf87df0041069984f4e1aa6d3479f33a5ac07d3d7dc4894da6c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.19.0/flowrs-tui-x86_64-apple-darwin.tar.xz"
      sha256 "4132d8d1d75d3da2e71299ee144e9e3ae668691bb81ac00d564bf8f908347574"
    end
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/jvanbuel/flowrs/releases/download/flowrs-tui-v0.19.0/flowrs-tui-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "261c02d61204c7862393995aca4d1c437218fe30bea27fe2948ff1c7c59b8ac4"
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
