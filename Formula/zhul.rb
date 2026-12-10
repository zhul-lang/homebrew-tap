class Zhul < Formula
  desc "Modern static-compiled embedded language and fast native Rust toolchain for bare-metal MCUs"
  homepage "https://zhul-lang.github.io/zhul/"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zhul-lang/zhul/releases/download/v0.3.0/zl-0.3.0-darwin-arm64.tar.gz"
      sha256 "REPLACE_WITH_SHA256"
    else
      url "https://github.com/zhul-lang/zhul/releases/download/v0.3.0/zl-0.3.0-darwin-x86_64.tar.gz"
      sha256 "REPLACE_WITH_SHA256"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/zhul-lang/zhul/releases/download/v0.3.0/zl-0.3.0-linux-x86_64.tar.gz"
      sha256 "REPLACE_WITH_SHA256"
    end
  end

  def install
    bin.install "bin/zl"
    doc.install "README.md" if File.exist?("README.md")
  end

  test do
    assert_match "zl 0.3.0", shell_output("#{bin}/zl --version")
  end
end
