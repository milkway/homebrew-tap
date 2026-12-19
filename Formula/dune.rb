class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.9.0"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.9.0/dune-aarch64-apple-darwin.tar.gz"
      sha256 "73a6e49710d3e7521577c868b5736faa417eedfda870c12cadda9738b61f0ab6"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.9.0/dune-x86_64-apple-darwin.tar.gz"
      sha256 "e040147b90c632430bfe5e15d5ee9cf107456105e9cea331bd536369583b23e5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.9.0/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "018e972235cb02b07b551857b52127befa9fd355119ed991e608504b82c70a2c"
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
