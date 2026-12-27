class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.1.0/wax-canary-0.1.0-macos-arm64.tar.gz"
  sha256 "14f5e6f6a2c6b3ae3bce75cbb70e78469278c685eabdcbd8c99bd4515ac81d9b"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/uinaf/wax-canary/releases/download/v0.1.0/wax-canary-0.1.0-linux-x64.tar.gz"
    sha256 "795a50a9d847b7765a331b4a227fe97b4fd99a5129c6e8b20ad7721fa0155977"
    depends_on arch: :x86_64
  end

  def install
    bin.install "wax-canary"
  end

  test do
    assert_equal "wax-canary #{version}", shell_output("#{bin}/wax-canary --version").strip
  end
end
