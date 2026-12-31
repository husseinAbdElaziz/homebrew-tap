# Homebrew formula. It installs the prebuilt binaries.
# scripts/release.sh makes it from packaging/djehuty.rb, so change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.8.0/djehuty-0.8.0-macos-universal.tar.gz"
  sha256 "bb5c39c0a24cc2834508d206daf7acc6650ecf88f8ff4bfe9192da95721b25a0"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.8.0/djehuty-0.8.0-linux-aarch64.tar.gz"
      sha256 "db68a7ce4115b4b57addcf747b3281734a7fc84d97a1bed264988d485bedd6ae"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.8.0/djehuty-0.8.0-linux-x86_64.tar.gz"
      sha256 "f994fe2315bde0cb10e76f399534504dad238e951374f0834a0d6839454dda3f"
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
