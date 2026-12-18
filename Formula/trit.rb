class Trit < Formula
  desc "lossless file compression with an optional ternary state space model"
  homepage "https://github.com/tritpack/trit"
  version "1.0.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/tritpack/trit/releases/download/v1.0.0/trit-v1.0.0-macos-arm64.tar.gz"
      sha256 "33c779ccb4f14103353570971122ad9118857d6dc9a6658e23a6a61594e2fe87"
    end
    on_intel do
      url "https://github.com/tritpack/trit/releases/download/v1.0.0/trit-v1.0.0-macos-x86_64.tar.gz"
      sha256 "d40b416d60c35c3dae0e016986e8b07f1834deb4ee75825c17760b05cd7c3f5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tritpack/trit/releases/download/v1.0.0/trit-v1.0.0-linux-arm64.tar.gz"
      sha256 "4eb2d7ecba678ce824fbc217630221d9cb7479c8de9b80e19b3323951c787a42"
    end
    on_intel do
      url "https://github.com/tritpack/trit/releases/download/v1.0.0/trit-v1.0.0-linux-x86_64.tar.gz"
      sha256 "42fb1eda5b6590eeaf31e660f76f60b5e46ab830d728782cdcfed412636bc6a6"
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
