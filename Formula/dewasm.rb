class Dewasm < Formula
  desc "Translate WebAssembly binaries into source code"
  homepage "https://github.com/dewasm/dewasm"
  url "https://static.crates.io/crates/dewasm/dewasm-0.2.0.crate"
  sha256 "57849dfeb9be560de107d5a8ae43cb5dd39cf07202657d226eb4f4baa1354e9c"
  license "MIT"

  bottle do
    root_url "https://github.com/dewasm/homebrew-tap/releases/download/dewasm-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "bc11f81eced19d67663a06b881debd733cbcfa71dc69e8f71efa264d702e6274"
    sha256 cellar: :any,                 x86_64_linux: "3dabc8c463509108f2c112e2dc283f79cad61be445d3e0d5cd619aa1606d08d9"
  end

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
