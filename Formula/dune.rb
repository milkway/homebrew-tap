class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.12.1"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.12.1/dune-aarch64-apple-darwin.tar.gz"
      sha256 "201c42a504d3908a0703aed15bacb80950c368b9e974cbdcf228ec24fe4613bb"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.12.1/dune-x86_64-apple-darwin.tar.gz"
      sha256 "aab2362a8d56b78b6b72b98e046169df05295bf9d4962f273ce9e5803ce2301e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.12.1/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98ca92cd74505dd2a933b38ce083c540a47fe874d9737fcf39ccc46c69d2e7a6"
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
