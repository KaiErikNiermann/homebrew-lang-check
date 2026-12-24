class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.8.0/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "be46870f97b7760e43e2cd04c3ab163d1c8f110de80162ac27dd857aefb742cb"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.8.0/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "c234e20e6ac7f2d2838fd5b4b6e1db5282073f8ac5cca3c8f98d0f377d2ac144"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.8.0/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c555bfd8af03f355daa78398bd809f1b7537bb57b877b14c5650751396cb7c9"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.8.0/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "485e9650cd8d74474bfa7cde08a407ddcb5e053efad997ab54d1a4f976ced41c"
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
