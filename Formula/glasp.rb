class Glasp < Formula
  desc "CLI tool for developing, managing, and deploying GAS code locally"
  homepage "https://github.com/takihito/glasp"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm64?
      url "https://github.com/takihito/glasp/releases/download/v1.0.0/glasp_v1.0.0_darwin_arm64.tar.gz"
      sha256 "e0e69b0a1f47a03bf8303c693596ae12349d63312744073defcec2712ed43149"
    else
      url "https://github.com/takihito/glasp/releases/download/v1.0.0/glasp_v1.0.0_darwin_amd64.tar.gz"
      sha256 "feae6af04c90c2acd8b2a1ae8a66cbb84913098905bfc674dbc2da73db0f262e"
    end
  end

  on_linux do
    if Hardware::CPU.arm64?
      url "https://github.com/takihito/glasp/releases/download/v1.0.0/glasp_v1.0.0_linux_arm64.tar.gz"
      sha256 "d99cdbde26f59fcd5d864290e8e8948446d9fae34c4fa454b8ebb5ac26ac0bc1"
    else
      url "https://github.com/takihito/glasp/releases/download/v1.0.0/glasp_v1.0.0_linux_amd64.tar.gz"
      sha256 "4d6b8fd9fffdde8d69e140d7bc3ad2202c661fd54837ac5862462414df8e9b43"
    end
  end

  def install
    bin.install "glasp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glasp version")
  end
end
