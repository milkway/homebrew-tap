class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.11.1"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.11.1/dune-aarch64-apple-darwin.tar.gz"
      sha256 "28a2922963c1480c86c47a8bc0304b7950f4e5902353edea1b388459ac4b65e2"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.11.1/dune-x86_64-apple-darwin.tar.gz"
      sha256 "741cce74b21c5a1493f4dc41a7ba81e8fd069c4a834e79940d251cbb9380a8d0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.11.1/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d396f79cfef8d895767e98f6aab4021d3608fd4a408a417dc6b9e127b2ae88b"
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
