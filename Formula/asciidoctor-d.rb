class AsciidoctorD < Formula
  desc "Native D implementation of the AsciiDoc/Asciidoctor toolchain"
  homepage "https://github.com/dlang-supplemental/asciidoctor-d"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dlang-supplemental/asciidoctor-d/releases/download/v0.4.0/asciidoctor-d-macos-arm64.tar.gz"
      sha256 "5f60d0315d7f4cec899748e6161bc57f760e86546ddbdc346a9f89046ae92273"
    end
    on_intel do
      url "https://github.com/dlang-supplemental/asciidoctor-d/releases/download/v0.4.0/asciidoctor-d-macos-x64.tar.gz"
      sha256 "da82cd1e2c65cfdfae8a9700d03e8d329db6843ea34ce33900ba5099b2096217"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/dlang-supplemental/asciidoctor-d/releases/download/v0.4.0/asciidoctor-d-linux-x64.tar.gz"
      sha256 "5a5c441f5d0d19546e978dbeabdd05860f0eef343f07f529adc87e15cb6e8224"
    end
  end

  def install
    bin.install "asciidoctor-d" if File.exist?("asciidoctor-d")
    prefix.install Dir["*"] if Dir[bin/"*"].empty?
  end
end
