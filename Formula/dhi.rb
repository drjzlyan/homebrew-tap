class Dhi < Formula
  desc "The agentic workspace IDE"
  homepage "https://github.com/drjzlyan/dhi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.7.1/dhi_darwin_arm64.tar.gz"
      sha256 "56a9d82000b76fa05ceccf6bd602e70d697ff8eb2af4f584664d31fde131b03e"
    end
    on_intel do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.7.1/dhi_darwin_amd64.tar.gz"
      sha256 "1ba6616db5df513b251e803f34d6469071be65f9b0b0c908cfba13e4de1b21bd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.7.1/dhi_linux_arm64.tar.gz"
      sha256 "0064fd5d26f4bbef6f3576f3af3bc0505deb81c9b9eb516518387324bfe2dc2d"
    end
    on_intel do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.7.1/dhi_linux_amd64.tar.gz"
      sha256 "223d1e56288f3cf9f4998932ad74201de62e81961f54fcc10a76b297c3d7b20f"
    end
  end
  def install
    bin.install "dhi"
  end

  def caveats
    <<~EOS
      Run `dhi` in a project directory. DHI uses the tools on your system
      (git, language servers, coding CLIs) and walks you through setup.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dhi version")
  end
end
