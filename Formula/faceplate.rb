class Faceplate < Formula
  desc "faceplate: live terminal dashboards that you and your agents both read. TOML boards over MCP tools, commands and files, with JSON output"
  homepage "https://github.com/vib-z/faceplate"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.1/faceplate-aarch64-apple-darwin.tar.xz"
      sha256 "9055b56aece5f90edf431aa76dfb703e81a85deb879efc1999cb72fd33b695c0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.1/faceplate-x86_64-apple-darwin.tar.xz"
      sha256 "4e985a25e03462233c9c74b2c357a01a27d3e8e9a3e764fc10ed7f7f2c1f0929"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.1/faceplate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "11cd715647b331b86b78a3de79f81cd25bcc56ad455912ec940d13a99ebb52fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.1/faceplate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8c83fdee4db985209c595dd082c280644fb0fe62c8466ae5d9c6d45de83088a1"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "faceplate"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "faceplate"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "faceplate"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "faceplate"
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
