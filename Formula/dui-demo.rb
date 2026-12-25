class DuiDemo < Formula
  desc "Official stock DUI component showcase and Craft-style interactive UI builder"
  homepage "https://github.com/dlang-supplemental/dui"
  version "0.6.0"
  license "BSL-1.0"

  on_macos do
    on_arm do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.6.0/dui-demo-0.6.0-macos-arm64.tar.gz"
      sha256 "f0098a7eee5eb756f090559297d9f78d7964bfbb387571172ea1ab38538f490a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.6.0/dui-demo-0.6.0-linux-arm64.tar.gz"
      sha256 "5046814a8fdbce85bc1c490f543e9c90933c99e37b3c8f02bbd07ca90d977cde"
    end
    on_intel do
      url "https://github.com/dlang-supplemental/dui/releases/download/v0.6.0/dui-demo-0.6.0-linux-x64.tar.gz"
      sha256 "8be806000183d1bc5524824afa6ebf086cd171a1e61af28dbc2ba93d45abe75d"
    end
  end

  def install
    bin.install "dui-demo"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/dui-demo --version")
  end
end
