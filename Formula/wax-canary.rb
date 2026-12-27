class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.2.0/wax-canary-0.2.0-macos-arm64.tar.gz"
  sha256 "874e00c325796789b5729abd6fabe397ef708a8f00f2ea8f5ee2b5ca73e25ca8"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.2.0/wax-canary-0.2.0-linux-arm64.tar.gz"
      sha256 "6a04ee484e43ba361d08a7cf1843e32cb54e0b95d0669131577fcdcad29aa90f"
    end
    on_intel do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.2.0/wax-canary-0.2.0-linux-x64.tar.gz"
      sha256 "5ae496916596943a2b94fbe456e3f875d237c2149bb60f058bf5ede21f61bf51"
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
