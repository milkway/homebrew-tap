class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.11.0"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.11.0/dune-aarch64-apple-darwin.tar.gz"
      sha256 "e2fc85a10113e3064c3b8596b5e8724a701d69666c48fa0b87f3dafe264a7c5b"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.11.0/dune-x86_64-apple-darwin.tar.gz"
      sha256 "68054c9c92a99be7233916e224df9d89bc2bbf859ee5fcea603762d332728345"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.11.0/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7083695d524ce5a0256126ae2027cfece1c0e47d70640cc387d06014ff28cba5"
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
