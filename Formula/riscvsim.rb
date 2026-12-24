class Riscvsim < Formula
  desc "RISC-V (RV32IM/RV64IM) 5-stage pipeline simulator"
  homepage "https://github.com/rawcache/riscvsim"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.1/riscvsim-macos-arm64.tar.gz"
      sha256 "7b252b27355c17a92dd21683238d6c6e4b2fc0fb9028971ebbd935e6afe9e0ce"
    end
    on_intel do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.1/riscvsim-macos-x86_64.tar.gz"
      sha256 "30ec6c8b141de4f1dea27928013bb2f4ac50d6c6803065e87f89222e69875ae4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.1/riscvsim-linux-arm64.tar.gz"
      sha256 "af93949b77088254093546a47862bdafcc432cc02d1eae22f051ff05996bfb4d"
    end
    on_intel do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.1/riscvsim-linux-x86_64.tar.gz"
      sha256 "23a75aff6834a273f93f375dea0ba26bd633d8cc9bd32ef275263cab176b14b1"
    end
  end

  def install
    bin.install "riscvsim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/riscvsim --version")
  end
end
