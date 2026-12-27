class WaxCanary < Formula
  desc "Check Wax release installations"
  homepage "https://github.com/uinaf/wax-canary"
  url "https://github.com/uinaf/wax-canary/releases/download/v0.3.0/wax-canary-0.3.0-macos-arm64.tar.gz"
  sha256 "e2a10fe9f2ca0ab73b16dbbdc99fb47943de515f2d06f8c1099ac16e4748553d"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.3.0/wax-canary-0.3.0-linux-arm64.tar.gz"
      sha256 "fd5d5189f62adba8c4de4adf2d3d63907b2b8256bf73b6bf0d61aafeb09278ed"
    end
    on_intel do
      url "https://github.com/uinaf/wax-canary/releases/download/v0.3.0/wax-canary-0.3.0-linux-x64.tar.gz"
      sha256 "87b7af349fe24fa40bb05f5250c80f33a41993e219b23af7c1ec170aa4020b50"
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
