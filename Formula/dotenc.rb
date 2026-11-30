class Dotenc < Formula
  desc "Git-native encrypted environments powered by your SSH keys"
  homepage "https://github.com/dotenc/dotenc"
  version "0.15.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.7/dotenc-darwin-arm64.tar.gz"
      sha256 "5ab77341f1aa90b6cd744c29ba22f91e2e056686963fda9210263310d41c6ee0"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.7/dotenc-darwin-x64.tar.gz"
      sha256 "4589b4dc4a66a36f6d66447260c4af340137b5e401be4bc9454bd4b4a54d7bf5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.7/dotenc-linux-arm64.tar.gz"
      sha256 "5394d250681075ce89ba39e6ad9d57bce01c3ef45465ca997d502ff66d6204ea"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.7/dotenc-linux-x64.tar.gz"
      sha256 "c371cb83974d73906062c223e172bbeac2c5b7d0d038721231ff8049e99985e6"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "dotenc-darwin-arm64" => "dotenc"
    elsif OS.mac? && Hardware::CPU.intel?
      bin.install "dotenc-darwin-x64" => "dotenc"
    elsif OS.linux? && Hardware::CPU.arm?
      bin.install "dotenc-linux-arm64" => "dotenc"
    else
      bin.install "dotenc-linux-x64" => "dotenc"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dotenc --version")
  end
end