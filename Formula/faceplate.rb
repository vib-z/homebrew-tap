class Faceplate < Formula
  desc "faceplate: live terminal dashboards that you and your agents both read. TOML boards over MCP tools, commands and files, with JSON output"
  homepage "https://github.com/vib-z/faceplate"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.3/faceplate-aarch64-apple-darwin.tar.xz"
      sha256 "543893dcd933d64f756e5001e007c178ea35918de709fa09e3ef768706e0b501"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.3/faceplate-x86_64-apple-darwin.tar.xz"
      sha256 "2698cabc943ff46e4e6fbd76393e696090ee8a45daab6d50a2d0c236ac5756ed"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.3/faceplate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c1695a2850430dedbdba3f51f8df4b3fec82733ff54f38f81bac07dbeace3ba1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.3/faceplate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c47d24cad684b62ec9e6f535600b41a275558d9be26dc3f99d627e3de91d9c7a"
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
