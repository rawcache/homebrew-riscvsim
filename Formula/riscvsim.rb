# Homebrew formula for the StudyRISC-V CLI.
#
# Lives in this repo as the source of truth; publish by copying into the
# tap repo `rawcache/homebrew-riscvsim` (Homebrew requires the `homebrew-`
# prefix on tap repo names). Users then run:
#
#   brew tap rawcache/riscvsim
#   brew install riscvsim
#
# The stable URLs point at the SAME GitHub release tarballs install.sh uses
# — one source of truth for release artifacts. The sha256 values are for the v0.1.0
# release assets; update url/sha256 together on each release.
# `brew install --HEAD riscvsim` builds from source (requires Rust).
class Riscvsim < Formula
  desc "RISC-V (RV32IM) 5-stage pipeline simulator for the terminal and browser"
  homepage "https://studyriscv.com"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/rawcache/riscvsim/releases/download/v0.1.0/riscvsim-macos-arm64.tar.gz"
      sha256 "b0b46d27a7b6513d52a8363c2aa61143ce2a52be17dbc87e8ed9d7984b9c2818"
    else
      url "https://github.com/rawcache/riscvsim/releases/download/v0.1.0/riscvsim-macos-x86_64.tar.gz"
      sha256 "f64b71a8ca6d757d40507f67562336d8fcb18fe9e1dea16ddf30cdf1cc2cd70f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/rawcache/riscvsim/releases/download/v0.1.0/riscvsim-linux-arm64.tar.gz"
      sha256 "6900c8608aeceae9b91e507a06744821616d1e1624acb3c07589b405fd5eabf2"
    else
      url "https://github.com/rawcache/riscvsim/releases/download/v0.1.0/riscvsim-linux-x86_64.tar.gz"
      sha256 "bd9468a9356876eb5d8c3c23d8ba3a00ff15aced53eb2d60b59a6a6f98e1b2ab"
    end
  end

  head "https://github.com/rawcache/riscvsim.git", branch: "main"

  depends_on "rust" => :build if build.head?

  def install
    if build.head?
      cd "cli" do
        system "cargo", "install", *std_cargo_args
      end
    else
      bin.install "riscvsim"
    end
  end

  def caveats
    <<~'EOS'
      run your first program:
        printf 'addi x1, x0, 5\naddi x2, x1, 3\n' > add.s
        riscvsim run add.s

      or step through it in the browser, cycle by cycle:
        riscvsim serve add.s
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/riscvsim --version")

    # run a real program through the pipeline and check for a clean finish
    (testpath/"add.s").write <<~ASM
      addi x1, x0, 5
      addi x2, x1, 3
      add  x3, x2, x1
    ASM
    output = shell_output("#{bin}/riscvsim run #{testpath}/add.s")
    assert_match "program complete", output
    assert_match(/x3:\s+0 -> 13/, output)
  end
end
