class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.8.2"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.8.2/dune-aarch64-apple-darwin.tar.gz"
      sha256 "42d0a4424357079b7991913c37112a7f9552a2806cbf6e764d7c5e00a0d87b2e"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.8.2/dune-x86_64-apple-darwin.tar.gz"
      sha256 "8c9530846f3c2d60af7380b5dd9b3150ae5944bc8833d4d02091b6c0dd6d9e22"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.8.2/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9fbd58c0c97b87f7876a527cd962cafe374d4495f788c752954708860bdb1d90"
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
