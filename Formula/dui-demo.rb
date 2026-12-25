class DuiDemo < Formula
  desc "Official stock DUI component showcase and Craft-style interactive UI builder"
  homepage "https://github.com/dlang-supplemental/dui"
  version "0.6.2"
  license "BSL-1.0"

  on_macos do
    on_arm do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.6.2/dui-demo-0.6.2-macos-arm64.tar.gz"
      sha256 "8a9ccdfaaaa9ef349bbff2a657add10171ad75a7068d6e49e1e53fe282f0e9d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.6.2/dui-demo-0.6.2-linux-arm64.tar.gz"
      sha256 "ef889fcc3349b3bb81ecbd738f79bdc779dd39020bb3c0f39df99bddf9c2fade"
    end
    on_intel do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.6.2/dui-demo-0.6.2-linux-x64.tar.gz"
      sha256 "c4a1169f70d6e466179db3c0ab066703c360526df748197a359e04a617aeccae"
    end
  end

  def install
    bin.install "dui-demo"
    pkgshare.install "GoogleSans.ttf", "GoogleSans-Italic.ttf", "OFL.txt"
  end

  test do
    assert_match "0.6.2", shell_output("#{bin}/dui-demo --version")
  end
end
