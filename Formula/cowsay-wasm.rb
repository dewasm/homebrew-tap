class CowsayWasm < Formula
  desc "Print messages in a speech bubble with an ASCII cow"
  homepage "https://github.com/dewasm/cowsay.wasm"
  url "https://github.com/dewasm/cowsay.wasm.git",
      tag:      "v0.4.0",
      revision: "09d71a8cf2da7fc26742fbcaf6da276c5a31a290"
  license "GPL-3.0-only"

  bottle do
    root_url "https://github.com/dewasm/homebrew-tap/releases/download/cowsay-wasm-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "43a410b99e9f2e856f3f02040d794e165e5b9a48bb76f5a4b688678d0a9fadbc"
    sha256 cellar: :any,                 x86_64_linux: "8d8ebdcfc1e2b1d9866b76d481c188009f097e2329d20eecd865b8b9c53db890"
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
