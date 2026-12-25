class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.1/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "4b9fbf59ee95127e21531f6209441c5390e7f7e563f0096f92b052e2aef60e63"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.1/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "72e017be05b1e41feaa11b66b9743693e39a8d9cc8e35d8eb86467cb3707f4f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.1/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71f14749e0d2b36879e73f276b84d9820334d21b156e6f5f70d5707d8b1d9152"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.1/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe8bc3f91e9983c3360159c2a2c708cd3b425a65b56ff5cb8915cb77f95febc4"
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
