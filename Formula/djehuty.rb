# Homebrew formula. It installs ready programs. Nothing is built on your machine.
# Made by scripts/release.sh from packaging/djehuty.rb: change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.1.0/djehuty-0.1.0-macos-universal.tar.gz"
  sha256 "859f3c7d16e73fc3ebd2fd77792d8759e1fdae8fcbc0d5aa49b4c4d6da4fdb30"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.1.0/djehuty-0.1.0-linux-aarch64.tar.gz"
      sha256 "8fb30686841f85e31230d3e85b769c4f55fd62a595cc6277d23f23063127534c"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.1.0/djehuty-0.1.0-linux-x86_64.tar.gz"
      sha256 "9907dd097c916535936bae8836602f1ac0b98a6c780bf8ccc198efe7ee8d7b21"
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
