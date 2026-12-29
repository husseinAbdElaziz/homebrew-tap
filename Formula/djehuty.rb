# Homebrew formula. It installs the prebuilt binaries.
# scripts/release.sh makes it from packaging/djehuty.rb, so change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.2/djehuty-0.7.2-macos-universal.tar.gz"
  sha256 "f9781445eaaf94d0bf1ecbb8025d446b1fbcfb86f5005756b45280a819e000ee"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.2/djehuty-0.7.2-linux-aarch64.tar.gz"
      sha256 "6314988bf2e0eb79a5438003a8b2a9049f689d9d58ddf457dc76ad48b041ab26"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.2/djehuty-0.7.2-linux-x86_64.tar.gz"
      sha256 "561f937dcaa5aeea986ffdf6b3bf409bc1b8bef719445d1e60a9008f1002f7d4"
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
