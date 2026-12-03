class CowsayWasm < Formula
  desc "Print messages in a speech bubble with an ASCII cow"
  homepage "https://github.com/dewasm/cowsay.wasm"
  url "https://github.com/dewasm/cowsay.wasm.git",
      tag:      "v0.4.1",
      revision: "96347e1032a37b839c7293666040e47700b98837"
  license "GPL-3.0-only"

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
