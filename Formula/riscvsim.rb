class Riscvsim < Formula
  desc "RISC-V (RV32IM/RV64IM) 5-stage pipeline simulator"
  homepage "https://github.com/rawcache/riscvsim"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.3.0/riscvsim-macos-arm64.tar.gz"
      sha256 "80dd00a1a0a5df8e2d4d5cb6bab99df8cc9d484ff44caf42dab8c7831f369a6e"
    end
    on_intel do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.3.0/riscvsim-macos-x86_64.tar.gz"
      sha256 "9aa2a1ec092b1e1600b05cf78ea4a5c63a485306bf81b775b428062276686815"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.3.0/riscvsim-linux-arm64.tar.gz"
      sha256 "0f49dcb8b9dda404fd1a590b4f7f9f645b1b9b330bd7dad0ebb0d444f17edcd0"
    end
    on_intel do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.3.0/riscvsim-linux-x86_64.tar.gz"
      sha256 "c34f5188e7c24dffd709be7f1bd74bb62758454a5031ca61080197562a1c5d78"
    end
  end

  def install
    bin.install "riscvsim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/riscvsim --version")
  end
end
