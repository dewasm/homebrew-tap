class CowsayWasm < Formula
  desc "Print messages in a speech bubble with an ASCII cow"
  homepage "https://github.com/dewasm/cowsay.wasm"
  url "https://github.com/dewasm/cowsay.wasm.git",
      tag:      "v0.4.1",
      revision: "96347e1032a37b839c7293666040e47700b98837"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/dewasm/homebrew-tap/releases/download/cowsay-wasm-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "42fd50b724f9ce8c111b9003c900df529015ec8974768e194fe82803f9301edc"
    sha256 cellar: :any,                 x86_64_linux: "5b6186cd19d4e7921ea61467e6f9b5cf67bb94e0c411f0ffd166f3da74a00220"
  end

  depends_on "perl" => :build

  def install
    system "make", "cowsay-native"
    bin.install "cowsay-native" => "cowsay.wasm"
  end

  test do
    assert_match "(cowsay.wasm #{version})", shell_output("#{bin}/cowsay.wasm --version")
    assert_match "< Hello from Homebrew >", shell_output("#{bin}/cowsay.wasm 'Hello from Homebrew'")
  end
end
