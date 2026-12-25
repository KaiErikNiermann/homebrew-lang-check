class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.0/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "cd9ef6d336d6477975520dfdf58f913ef09a21840ca299a57411a71d4a72b1bd"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.0/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "29a87aa55acec947dfe40fb65e2dbfab42775b5ae0b7347997d68e23801c52b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.0/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c5558702649365deccd38647e49694b4addb715df9fe5e30ae773bcd0fe1e8d"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.0/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a2a3c1c7c72967b07bbe25eb02695e801e60e8e4523be046330b4bc97e7e31a"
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
