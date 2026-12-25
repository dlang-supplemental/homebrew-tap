class DuiDemo < Formula
  desc "Official pure-stock DUI component showcase with local version switching"
  homepage "https://github.com/dlang-supplemental/dui"
  version "0.7.0"
  license "BSL-1.0"

  on_macos do
    on_arm do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.7.0/dui-demo-0.7.0-macos-arm64.tar.gz"
      sha256 "aed91c6ddf0b93f811b35aac3dae930aa8e35248061e23fffa03d87ca2a5bd7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.7.0/dui-demo-0.7.0-linux-arm64.tar.gz"
      sha256 "12ab8e3249e70ed9f5d58cbb1dddf6290b6ab208b7a0ce6fc99a5ca1c8d98519"
    end
    on_intel do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.7.0/dui-demo-0.7.0-linux-x64.tar.gz"
      sha256 "ee5571c34fd1ea527241da6d20c5464ff07be418d7d43919231edf4098981252"
    end
  end

  def install
    bin.install "dui-demo"
    pkgshare.install "GoogleSans.ttf", "GoogleSans-Italic.ttf", "OFL.txt"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/dui-demo --version")
  end
end
