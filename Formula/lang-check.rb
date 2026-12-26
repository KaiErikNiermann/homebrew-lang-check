class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.9.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.4/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "5f8593b33218f7d5ca2992bc9f37bd1a08ce1a6f539729e74513a029daece5f6"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.4/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "8e4db417be6496816f356e0adb474a67975e8f2780b7ab581e03f434b91be478"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.4/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d7b18ca599a268aaabe09ebad71e70b2e39fcd81e059538aafd9281635dbc75c"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.4/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc5b210d4a9e2c34f568e312925607d20a394fc25250f8cc19a9b3f3e7fd013c"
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
