class DubPublish < Formula
  desc "Automate DUB package publishing and release checks for D projects"
  homepage "https://github.com/dlang-supplemental/dub-publish"
  version "0.5.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dlang-supplemental/dub-publish/releases/download/v0.5.10/dub-publish-macos-arm64-v0.5.10.tar.gz"
      sha256 "f2b9d781fe48d774fb2ab32025d4af8ae371dddd5f8ecb542ff55fedb38c04ab"
    end
    on_intel do
      url "https://github.com/dlang-supplemental/dub-publish/releases/download/v0.5.10/dub-publish-macos-x64-v0.5.10.tar.gz"
      sha256 "9c027baafda2cdf96d7df7276d8d676e503bf9aae79f0b970013db93818d5b43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dlang-supplemental/dub-publish/releases/download/v0.5.10/dub-publish-linux-x64-v0.5.10.tar.gz"
      sha256 "4ec8b07edfcef317e15e0e2f76283a5d59a4d2dab0f827e6aee1ba56079919a1"
    end
  end

  def install
    bin.install "dub-publish" if File.exist?("dub-publish")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
