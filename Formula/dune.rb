class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.10.0"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.10.0/dune-aarch64-apple-darwin.tar.gz"
      sha256 "b360987f9c3e8a219ac4d88e346a6642f9856bab4c5201895930bdef10d9f7e0"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.10.0/dune-x86_64-apple-darwin.tar.gz"
      sha256 "5e70586da842edebc4ef783dace0b463f0e72406776143e84b45a78d397d3e8f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.10.0/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2dc649907b5518fae0de14372aa73afef38be484a976f3b0c3aeb1c17cc3f04"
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
