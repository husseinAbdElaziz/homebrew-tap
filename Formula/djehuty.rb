# Homebrew formula. It installs the prebuilt binaries.
# scripts/release.sh makes it from packaging/djehuty.rb, so change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.3/djehuty-0.7.3-macos-universal.tar.gz"
  sha256 "728febf2a908aecb96094ebd29316c565644433cffc853e8769d8a0a1c97e519"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.3/djehuty-0.7.3-linux-aarch64.tar.gz"
      sha256 "b78192f45e3b81606c63534a9ee9d7e14896eefd65a83f096b9ae07cae15be61"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.3/djehuty-0.7.3-linux-x86_64.tar.gz"
      sha256 "159160b0624f8d9b4f98a55fc297952f283e75caa8fffb19ce3137d67af5976c"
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
