class Rm4 < Formula
  desc "Implementation of the m4 macro processor, compatible with GNU m4 1.4"
  homepage "https://milkway.github.io/rm4/"
  version "0.1.1"
  license "BSD-2-Clause"

  on_macos do
    on_arm do
      url "https://github.com/milkway/rm4/releases/download/v0.1.1/rm4-aarch64-apple-darwin.tar.gz"
      sha256 "c69735f92f85afa89efcae37403fc80ef7e60378d5fdd62b5a9d639b4f4d391b"
    end
    on_intel do
      url "https://github.com/milkway/rm4/releases/download/v0.1.1/rm4-x86_64-apple-darwin.tar.gz"
      sha256 "8c9e093196483209ba19ef7810be176662effd657957b90ed56de85c8616e01d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/rm4/releases/download/v0.1.1/rm4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "880589ba2fe4f656da760ff160ec8275d9eeb6041f05ba5f59349c8b92362cdb"
    end
  end

  def install
    bin.install "rm4"
  end

  test do
    (testpath/"t.m4").write "define(`hello', `Hello, $1!')hello(`world')\n"
    assert_equal "Hello, world!\n", shell_output("#{bin}/rm4 #{testpath}/t.m4")
  end
end
