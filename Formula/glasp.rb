class Glasp < Formula
  desc "CLI tool for developing, managing, and deploying GAS code locally"
  homepage "https://github.com/takihito/glasp"
  version "0.5.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm64?
      url "https://github.com/takihito/glasp/releases/download/v0.5.4/glasp_v0.5.4_darwin_arm64.tar.gz"
      sha256 "b59f16925aa12d2c8cd41f7e4850b6f09a6158ebb86fd4e5846b8763cee94a63"
    else
      url "https://github.com/takihito/glasp/releases/download/v0.5.4/glasp_v0.5.4_darwin_amd64.tar.gz"
      sha256 "f92e1d23205d40d7875865f485385c7602086aabff5e397787feab16e6dee248"
    end
  end

  on_linux do
    if Hardware::CPU.arm64?
      url "https://github.com/takihito/glasp/releases/download/v0.5.4/glasp_v0.5.4_linux_arm64.tar.gz"
      sha256 "4475bc4b078e332745fef213f712723b7de97f399162bbf2e6c242455a3126b3"
    else
      url "https://github.com/takihito/glasp/releases/download/v0.5.4/glasp_v0.5.4_linux_amd64.tar.gz"
      sha256 "1e12f56463e075ed256c1ad9ee1d2dc63b802331f3e82f2a132d6b7942f3bc09"
    end
  end

  def install
    bin.install "glasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glasp version")
  end
end
