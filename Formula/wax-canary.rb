class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.4.0/wax-canary-0.4.0-macos-arm64.tar.gz"
  sha256 "acae0cc9b0514353429a531f5c5d23480dbb2f4922025dae4ccc85cb130c5e0b"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.4.0/wax-canary-0.4.0-linux-arm64.tar.gz"
      sha256 "d3436b704ef402e05d693631aa71cbaa35430d8514b41f911fccd6aa541e6967"
    end
    on_intel do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.4.0/wax-canary-0.4.0-linux-x64.tar.gz"
      sha256 "bb2e5a9c28285c2b3907d317463bc99d32bbd80e8968b14b314cd371867dda9c"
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
