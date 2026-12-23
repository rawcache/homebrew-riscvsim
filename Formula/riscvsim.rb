class Riscvsim < Formula
  desc "RISC-V (RV32IM/RV64IM) 5-stage pipeline simulator"
  homepage "https://github.com/rawcache/riscvsim"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.0/riscvsim-macos-arm64.tar.gz"
      sha256 "4f820de3a4da398f8cd2471787d965c6983c043c5c29cd69acc2e9e6443db9d7"
    end
    on_intel do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.0/riscvsim-macos-x86_64.tar.gz"
      sha256 "14313f9ca1939dd376ed5607e94f2e325a289d7d4c0c9dbc9419bb680f619998"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.0/riscvsim-linux-arm64.tar.gz"
      sha256 "0081259dacadd31cb9d528c18bd00a69d7ffaab4d8cf50873f76da97fcc9480b"
    end
    on_intel do
      url "https://github.com/rawcache/riscvsim/releases/download/v0.4.0/riscvsim-linux-x86_64.tar.gz"
      sha256 "d1c3e28250f1006048aac4f57d3b82f696ee2fe677c32e540a6482efe159a598"
    end
  end

  def install
    bin.install "riscvsim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/riscvsim --version")
  end
end
