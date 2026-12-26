class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.9.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.3/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "366207f85a5f6a053eece3dad88f583e6171aa02c66dfa00c7419bae36340be6"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.3/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "d3db565acf00b9b12e64e939611d795f77261b800b3c478954f0eb76026cc680"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.3/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa4d77b122611da50366229c35ea8826b9557626ee47b86c0abd3f300a4a0118"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.3/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c9495813cab3868ce521193c3bc6553f71e75d5c5421201055275caa0092766"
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
