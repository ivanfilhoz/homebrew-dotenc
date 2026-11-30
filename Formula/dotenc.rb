class Dotenc < Formula
  desc "Git-native encrypted environments powered by your SSH keys"
  homepage "https://github.com/dotenc/dotenc"
  version "0.15.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.8/dotenc-darwin-arm64.tar.gz"
      sha256 "79f9e1e2e471d742d0d39dad93915dbea6812b32315c93913852839659654cb0"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.8/dotenc-darwin-x64.tar.gz"
      sha256 "7c5cd77ed6ec7aa1bcefd83e24671808ab25b0ff83bf9ca816ca407e9b8951a5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.8/dotenc-linux-arm64.tar.gz"
      sha256 "d548c5252b353b59a569cee2c5d5a0c7db27b73f9d73cbb04d1ab83a232d6c15"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.15.8/dotenc-linux-x64.tar.gz"
      sha256 "7194d6263f1255e3262f60547779ae01a96f4aef40823048eff2f1e8eb72208b"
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