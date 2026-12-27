# Homebrew formula. It installs the prebuilt binaries.
# scripts/release.sh makes it from packaging/djehuty.rb, so change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.4.0/djehuty-0.4.0-macos-universal.tar.gz"
  sha256 "9321471d18fa36431e8c9a3d8ebd0f44e063079e9f28155857bece9868f7d622"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.4.0/djehuty-0.4.0-linux-aarch64.tar.gz"
      sha256 "e7a061ade235ab29fb7075fccb43cabb6e38367015449c07bd6cbe73375551ad"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.4.0/djehuty-0.4.0-linux-x86_64.tar.gz"
      sha256 "a9d056ebf75df14b31500344f48c588da6b7cf9d82eff96da936833b27bf61f3"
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
