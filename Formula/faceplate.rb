class Faceplate < Formula
  desc "faceplate: live terminal dashboards that you and your agents both read. TOML boards over MCP tools, commands and files, with JSON output"
  homepage "https://github.com/vib-z/faceplate"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.0/faceplate-aarch64-apple-darwin.tar.xz"
      sha256 "3650b64dc3c1518a97b12dae43a8794764b792a6412a3fd4f013f5f8fa4e4841"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.0/faceplate-x86_64-apple-darwin.tar.xz"
      sha256 "6919fd8c7c638782abe6d47949c6df46abd3fe670f6ea58d7793ed27bc0793da"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.0/faceplate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "be34d0e5ae80d557bcda164643a2294d7b81f11797672599a40ad23065cc8a32"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.0/faceplate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "abebf03b96b7f53b4ec0aff4be53518eb2d0d32e8be37b7bbbeca39d807f6567"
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
