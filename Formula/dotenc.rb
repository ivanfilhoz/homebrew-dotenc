class Dotenc < Formula
  desc "Git-native encrypted environments powered by your SSH keys"
  homepage "https://github.com/dotenc/dotenc"
  version "0.16.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.1/dotenc-darwin-arm64.tar.gz"
      sha256 "6ccba6e525cb286ef4827510bf08ff81e34967b1d3b714a20919f06fc0c07c88"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.1/dotenc-darwin-x64.tar.gz"
      sha256 "b4cd311135d4d51ed6a8c193157387172725de8f70b3619611e9bae4ddd97256"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.1/dotenc-linux-arm64.tar.gz"
      sha256 "a8add398860fe562e8cdac8dca5ab3b7cd21136b74e286cff50ee03245fe5c05"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.1/dotenc-linux-x64.tar.gz"
      sha256 "77a8f1e828468864f0eaa55a7ff50811fe17047af04010ad8a4a426e496d7897"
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