class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.7.1/wax-canary-0.7.1-macos-arm64.tar.gz"
  sha256 "54d15403a348730e13a21f53fa3278ac085a523072b8f77ebcae851ba6666f46"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.7.1/wax-canary-0.7.1-linux-arm64.tar.gz"
      sha256 "dc0b3b46339b090d7012e506fc9fee5e389343f182a091586fc7b2b1a6e1495c"
    end
    on_intel do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.7.1/wax-canary-0.7.1-linux-x64.tar.gz"
      sha256 "af401ab1327c7e0acb11f86566a886de3750fe11295a89360eecb69362e95786"
    end
  end

  def install
    bin.install "wax-canary"
  end

  test do
    assert_equal "wax-canary #{version}", shell_output("#{bin}/wax-canary --version").strip
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/wax-canary --version --json")).fetch("version")
  end
end
