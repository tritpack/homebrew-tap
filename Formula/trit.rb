class Trit < Formula
  desc "lossless file compression with an optional ternary state space model"
  homepage "https://github.com/tritpack/trit"
  version "1.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/tritpack/trit/releases/download/v1.5.0/trit-v1.5.0-macos-arm64.tar.gz"
      sha256 "91800b8dc6e798ae384e3216cfd750e7ec8c6601657f1b90e2cc93ddf04f8386"
    end
    on_intel do
      url "https://github.com/tritpack/trit/releases/download/v1.5.0/trit-v1.5.0-macos-x86_64.tar.gz"
      sha256 "1e3fa1459fed0dc4275e04e54fb62a7a4c60ebfe630bb50b39f5402abcd302ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tritpack/trit/releases/download/v1.5.0/trit-v1.5.0-linux-arm64.tar.gz"
      sha256 "f1304bf52bf3f4c3277242ec38490011a37687069a76319c00fb978d266b1331"
    end
    on_intel do
      url "https://github.com/tritpack/trit/releases/download/v1.5.0/trit-v1.5.0-linux-x86_64.tar.gz"
      sha256 "9b4c2c8c1aba972beecd7b6308a124066a0d0d03f38ee1a3b6a271f1c7b3dfb9"
    end
  end

  def install
    bin.install "trit"
  end

  test do
    input = "ternary round trip\n" * 128
    (testpath/"input").write input
    system bin/"trit", "-c", "input", "input.trit"
    system bin/"trit", "-d", "input.trit", "output"
    assert_equal input, (testpath/"output").read
  end
end
