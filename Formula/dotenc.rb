class Dotenc < Formula
  desc "Git-native encrypted environments powered by your SSH keys"
  homepage "https://github.com/dotenc/dotenc"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.0/dotenc-darwin-arm64.tar.gz"
      sha256 "175bc1634190d908374352875e3ed876fa619c9d2e5e14d2e3e4c53cd427da6b"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.0/dotenc-darwin-x64.tar.gz"
      sha256 "4ac14c336f66fb696e60fc493b4c6cd96119308c68f42214e17ec3edd75c6ab2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.0/dotenc-linux-arm64.tar.gz"
      sha256 "5bc784495f705f3e32c939c9c200ebc1568af801016c4e3360bc88181e31893f"
    else
      url "https://github.com/dotenc/dotenc/releases/download/v0.16.0/dotenc-linux-x64.tar.gz"
      sha256 "04c5c0e8cacc87c5257d04743117c4ca7d85b08d889dc22c0e7d30955af12524"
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