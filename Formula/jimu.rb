class Jimu < Formula
  desc "Lightweight agent runtime & TUI"
  homepage "https://github.com/what1f/jimu"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/what1f/jimu/releases/download/v0.1.0/jimu-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a0ac9dc4a4704d2366976b389880052d3896fc8de7b17db9974c656cd910546b"
    else
      url "https://github.com/what1f/jimu/releases/download/v0.1.0/jimu-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1aee3e6f55456e35f109dae5bd694d363dfab11c26a6bc38b87f1c6901f63ebe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/what1f/jimu/releases/download/v0.1.0/jimu-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c840d9b9173644a988ac08663ea42160e65732bc8faf9e19daf91c834797188"
    else
      url "https://github.com/what1f/jimu/releases/download/v0.1.0/jimu-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c54cd5c9024107ebe2159d6aa59633e2e78ce8dd50dc73940d2bbc9268b898f8"
    end
  end

  def install
    bin.install "jimu"
  end

  test do
    assert_match "jimu 0.1.0", shell_output("#{bin}/jimu --version")
  end
end
