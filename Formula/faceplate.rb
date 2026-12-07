class Faceplate < Formula
  desc "faceplate: live terminal dashboards that you and your agents both read. TOML boards over MCP tools, commands and files, with JSON output"
  homepage "https://github.com/vib-z/faceplate"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.2/faceplate-aarch64-apple-darwin.tar.xz"
      sha256 "56aa686d40ebc8cea67b735bc23e26d0c8aea2fa4e340eee7e80ca6dd7d27fd5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.2/faceplate-x86_64-apple-darwin.tar.xz"
      sha256 "25bf9d9d0050b475bc7b2ec20b5fc120e6b8de1a38a399ec7e2486ebfde48b6c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.2/faceplate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fa43725cbc3d0e89729bf200e3bdf5cb3f7dd82d551d7f2cd62019d7e77fdd40"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vib-z/faceplate/releases/download/v0.1.2/faceplate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cf5cc6182a369689cfafe0511e5578bb414dc7bf05d1aa729f48a20215b6316f"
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
