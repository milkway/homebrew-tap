class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.8.3"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.8.3/dune-aarch64-apple-darwin.tar.gz"
      sha256 "be797fa4107d8dfd8716c9b3112bc1de3c4278bc717a62e33e03fa95e1b8b30c"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.8.3/dune-x86_64-apple-darwin.tar.gz"
      sha256 "1bac1d8a413b2e8c924f805464890d9752ee85784d66bbde71f17b28d60373ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.8.3/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cb6ffdb24c2d18b5f41ebb82cc9f97f6acb920973fabb34c87472a127b98031e"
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
