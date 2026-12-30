class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.0/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "db8eaf8fdd8ed532de36313c47fde3ccbe93b1eff565989d4587694fbd3d3fac"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.0/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "e4e26651b10413bf15fc668110a4052646c68291f9a04a9cef0c9268fd41b175"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.0/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0efe38b4524d67c4ec82b597f66284a121658beae09ed6346df8a5dba74494c"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.0/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2320417b2463aac3cea4133dfa9ec1e8f32f0f2ef986545fd4fe23a57f178d6"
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
