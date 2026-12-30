class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.10.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.2/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "9101ab8a4d02b71294be05cf456f79893ff1fce10ff8e657b2b33734b08e9629"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.2/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "0ba0b51c6c630f63ba18ca85cd0e75a26988c0d328477130c21ffc1307b3c106"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.2/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "99455eecf6020ad3c4b153e56442057539b03d64950cf33d9b786cac9eb57269"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.2/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20b3d37fc0976d1c2bc429e5d43b6bc173f0573ce495390060f24857364a8cc9"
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
