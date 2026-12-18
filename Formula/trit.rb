class Trit < Formula
  desc "lossless file compression with an optional ternary state space model"
  homepage "https://github.com/tritpack/trit"
  url "https://github.com/tritpack/trit/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "f6cd3aa6f50dd789174cd20ca668a7ee38fb5115fbafb62967299965ddf408e1"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/trit-cli")
  end

  test do
    input = "ternary round trip\n" * 128
    (testpath/"input").write input
    system bin/"trit", "-c", "input", "input.trit"
    system bin/"trit", "-d", "input.trit", "output"
    assert_equal input, (testpath/"output").read
  end
end
