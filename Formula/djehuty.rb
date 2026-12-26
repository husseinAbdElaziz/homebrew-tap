# Homebrew formula. It installs ready programs. Nothing is built on your machine.
# Made by scripts/release.sh from packaging/djehuty.rb: change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.1.2/djehuty-0.1.2-macos-universal.tar.gz"
  sha256 "e619ee31cb582bcb97c046b31a25155b85e3a855ed8572f546128dd09fc34cae"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.1.2/djehuty-0.1.2-linux-aarch64.tar.gz"
      sha256 "781d79080f5ec97ad94a67b8a3da3e021c69dc938392e16c340d3a3aa3dd67d7"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.1.2/djehuty-0.1.2-linux-x86_64.tar.gz"
      sha256 "4a55a1ce856e65b456a4842f874aa1ebd8fc4554621102651a7d49c9267eb1bd"
    end
  end

  def install
    bin.install "djehuty"
    # The helper for the Apple model must sit next to djehuty.
    bin.install "djehuty-apple" if OS.mac?
  end

  def caveats
    <<~EOS
      Set it up with:
        djehuty init
      After an upgrade:
        djehuty daemon restart
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/djehuty version")
    assert_match "_dj_on_redraw", shell_output("#{bin}/djehuty init zsh")
    assert_match "_dj_precmd", shell_output("#{bin}/djehuty init bash")
  end
end
