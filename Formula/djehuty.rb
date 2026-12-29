# Homebrew formula. It installs the prebuilt binaries.
# scripts/release.sh makes it from packaging/djehuty.rb, so change it there.
class Djehuty < Formula
  desc "Fast, private AI help in the terminal"
  homepage "https://github.com/husseinAbdElaziz/djehuty"
  # The Mac archive. Linux picks its own below.
  url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.0/djehuty-0.7.0-macos-universal.tar.gz"
  sha256 "37b78e4dcbab49ae6c18c41a5721f8f78a49a6cbd4cec644e103bda0d7ad81f6"
  license "MIT"

  on_macos do
    # Must be inside on_macos, or brew refuses the formula on Linux.
    depends_on macos: :tahoe
  end

  on_linux do
    on_arm do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.0/djehuty-0.7.0-linux-aarch64.tar.gz"
      sha256 "1032b1afe086f5cbd668cc87ff6b947baa75b147d536c2fe5eb249fe60e5bc8c"
    end
    on_intel do
      url "https://github.com/husseinAbdElaziz/djehuty/releases/download/v0.7.0/djehuty-0.7.0-linux-x86_64.tar.gz"
      sha256 "66544fd8ff6ba2bbdd3b4dba724f58850ad19906943b645266e1c7861408d126"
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
