class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.12.0"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.12.0/dune-aarch64-apple-darwin.tar.gz"
      sha256 "62dec6af49a92b1f59bb2b87a761cf6782df19b6f226b1f405c669e6bbdf67c8"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.12.0/dune-x86_64-apple-darwin.tar.gz"
      sha256 "1f1a060f8f9f94b9a5a8b68384c9f6ae1c598a2c92f3e1aea6981d41089c6a8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.12.0/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55a88f6491f52852cc11b677cd5f1808abbc558bbf551b1bf9acf1d7a325757b"
    end
  end

  # homebrew-core's `dune` is the OCaml build system; both install `bin/dune`.
  conflicts_with "dune", because: "both install a `dune` binary"

  def install
    bin.install "dune"
  end

  test do
    (testpath/"rc.cir").write <<~EOS
      rc low-pass
      vin 1 0 dc 0 ac 1
      r1 1 2 1k
      c1 2 0 159.155n
      .ac dec 10 10 1meg
      .end
    EOS
    system bin/"dune", "-b", testpath/"rc.cir", "-r", testpath/"rc.raw"
    assert_path_exists testpath/"rc.raw"
  end
end
