class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.1.0/wax-canary-0.1.0-macos-arm64.tar.gz"
  sha256 "f9a16dbf767a7257f52f8a44c18ca915b681eec8f1d655832bf27191b56908bb"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/uinaf/wax-canary/releases/download/v0.1.0/wax-canary-0.1.0-linux-x64.tar.gz"
    sha256 "38519e6abd63688cef91df0dfe1122e42d7f015baca64ab37cdd07c3c8fa1694"
    depends_on arch: :x86_64
  end

  def install
    bin.install "wax-canary"
  end

  test do
    assert_equal "wax-canary #{version}", shell_output("#{bin}/wax-canary --version").strip
  end
end
