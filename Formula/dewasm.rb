class Dewasm < Formula
  desc "Translate WebAssembly binaries into source code"
  homepage "https://github.com/dewasm/dewasm"
  url "https://static.crates.io/crates/dewasm/dewasm-0.2.0.crate"
  sha256 "57849dfeb9be560de107d5a8ae43cb5dd39cf07202657d226eb4f4baa1354e9c"
  license "MIT"

  depends_on "rust" => :build
  depends_on "bash" => :test

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"empty.wat").write '(module (func (export "_start")))'
    system bin/"dewasm", "empty.wat", "--target", "bash", "--mode", "standalone", "-o", "empty.sh"
    system formula_opt_bin("bash")/"bash", "empty.sh"
  end
end
