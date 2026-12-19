class Dune < Formula
  desc "Circuit simulator derived from Berkeley SPICE3f5 and ngspice (`dune` command)"
  homepage "https://milkway.github.io/dune/"
  version "0.9.1"
  license all_of: ["BSD-3-Clause", "ECL-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/milkway/dune/releases/download/v0.9.1/dune-aarch64-apple-darwin.tar.gz"
      sha256 "887d379c90f1e1a06d60eaf4a67e2edb3922c2cb8a31c587474b76842bf45176"
    end
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.9.1/dune-x86_64-apple-darwin.tar.gz"
      sha256 "85c74f5e811d36c789eec80bdc135929f36a3a0ce60431b27fff686b8663cb3c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/milkway/dune/releases/download/v0.9.1/dune-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be6e2042126020b88e537394ba7d07942c00861a44434b91d4bcc76dc5c929bc"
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
