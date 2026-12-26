# Homebrew formula. It installs ready programs. Nothing is built on your machine.
# Made by scripts/release.sh from packaging/djehuty.rb: change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.2.0/djehuty-0.2.0-macos-universal.tar.gz"
  sha256 "accf8348d0e72b80be007ea25d62fc453a5ab2141fd73428d4b47e98717a97d5"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.2.0/djehuty-0.2.0-linux-aarch64.tar.gz"
      sha256 "5797ad13aad6ccccf399a3a0fc6d050af3803a27e75e44805ec6c4e3e475e403"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.2.0/djehuty-0.2.0-linux-x86_64.tar.gz"
      sha256 "55b058513ea28bfc7a029bf7bd39931f38d86ca28b2f72bdd13a5c026f254a14"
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
