# Homebrew formula. It installs the prebuilt binaries.
# scripts/release.sh makes it from packaging/djehuty.rb, so change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.5.0/djehuty-0.5.0-macos-universal.tar.gz"
  sha256 "9905826b128d087ef38009cf6c8945935d91b8169c33f9423927a1f58ab5125e"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.5.0/djehuty-0.5.0-linux-aarch64.tar.gz"
      sha256 "7f172722bdb8d9580c7a38eddb357b5f81eb7bb55a77bdb9360e3a3aea8133c7"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.5.0/djehuty-0.5.0-linux-x86_64.tar.gz"
      sha256 "500eded49940e3e7bbaee02d13469791259ed8f88be9c7c85d428654ad9f686a"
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
