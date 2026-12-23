class Dubx < Formula
  desc "Extended CLI workflow helpers for the D DUB package manager"
  homepage "https://github.com/dlang-supplemental/dubx"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dlang-supplemental/dubx/releases/download/v0.6.0/dubx-macos-arm64-v0.6.0.tar.gz"
      sha256 "13626bd423d2196a04a406bc655a0a14ded83b60ed5b025f42f6ed01fb8ab1d6"
    end
    on_intel do
      url "https://github.com/dlang-supplemental/dubx/releases/download/v0.6.0/dubx-macos-x64-v0.6.0.tar.gz"
      sha256 "4bbde2c76df3326ee8d06eb2c600e3c00a61a7dd7be0e1068fdfe03bdabebe65"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dlang-supplemental/dubx/releases/download/v0.6.0/dubx-linux-x64-v0.6.0.tar.gz"
      sha256 "529b4c44b294aaf90b47e83d6fc8ff48a15552a53dff44928286cc85123d1819"
    end
  end

  def install
    bin.install "dubx" if File.exist?("dubx")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
