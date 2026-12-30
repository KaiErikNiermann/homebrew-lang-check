class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.10.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.1/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "a0b20691febf5dd822fda3de18c9b8787f87c9d9ac51a14d5fc77368f5df8549"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.1/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "81ac7d767d6f0612df165a01622bddf81600becce3e942a8d38c01b9e7b637f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.1/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "21b8ca1c53eb8b979faad7b5c756a08102f0b86c99f3d7fbcba4e17fcda83dbe"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.10.1/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0337f064d9d5a2fa4b2f4de1f34783de6ddebf385121b4d4f1c819a365fa8e08"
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
