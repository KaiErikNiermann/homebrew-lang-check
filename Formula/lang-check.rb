class LangCheck < Formula
  desc "Multilingual prose linter with tree-sitter extraction and pluggable checking engines"
  homepage "https://github.com/KaiErikNiermann/LangCheck"
  version "0.9.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.5/language-check-aarch64-apple-darwin.tar.gz"
      sha256 "8c98e5c551dd3297b8a22850a8bd2b0f108b312151ada4364d2af3ec9ca3d4aa"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.5/language-check-x86_64-apple-darwin.tar.gz"
      sha256 "88bb6e7ce03ad1c8ddcbfa578acb91c446cbfbeede9f8224c427b2121951ac46"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.5/language-check-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54dd57ce7fb214ec7f627d7e1f2c4d00e9ba89d8f1e2b8e75fe4f44dca63f46b"
    else
      url "https://github.com/KaiErikNiermann/LangCheck/releases/download/v0.9.5/language-check-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71282ad781ec21820e61c4945f021b463dd331e058471022404fce07ed975f46"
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
