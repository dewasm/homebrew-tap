class Dewasm < Formula
  desc "Translate WebAssembly binaries into source code"
  homepage "https://github.com/dewasm/dewasm"
  url "https://static.crates.io/crates/dewasm/dewasm-0.2.0.crate"
  sha256 "79554a8c01ecb241837a8ad776e06e0494d7e18afb9c9e764323d5c15ee9fea08"
  license "MIT"

  depends_on "rust" => :build
  depends_on "bash" => :test

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"empty.wat").write '(module (func (export "_start")))'
    system bin/"dewasm", "empty.wat", "--target", "bash", "--mode", "standalone", "-o", "empty.sh"
    system Formula["bash"].opt_bin/"bash", "empty.sh"
  end
end
