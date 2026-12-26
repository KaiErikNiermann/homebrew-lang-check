class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.2/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "ff6ce4bef3af86c245703e499cf48caaa7df0cbe0b0eeed49f54d70851d54223"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.2/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "790220047336d4263a63380f8864abecb4591ff0d2dc66ddc658840ea9a48c41"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.2/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d381f12a33dae2312ec2a89aa314124b42a18020c2585b65b5f5a5f6bc33275f"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.2/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00a6d88ee5e6cf1215ae6fc881c3d82c5cb61b874b8f4608c0e2140fa9523ba9"
    end
  end

  def install
    bin.install "language-check"
    bin.install "language-check-server"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/language-check --version")
  end
end
