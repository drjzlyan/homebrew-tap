class Dhi < Formula
  desc "Your virtual office in the terminal: an IDE with a team of AI agents"
  homepage "https://github.com/drjzlyan/dhi"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.8.0/dhi_darwin_arm64.tar.gz"
      sha256 "748194710baaf20fd7317c0026a6e7fb78d46d3e244ec29638042bd391e25db8"
    end
    on_intel do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.8.0/dhi_darwin_amd64.tar.gz"
      sha256 "50546c86a49f85279f07701172faa8459681bd1abbcb572f782a2c30d74d202d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.8.0/dhi_linux_arm64.tar.gz"
      sha256 "c596b112e526e6a7c065ab5ab6015543775f21d1aaea9ad9b9879aba998e7dce"
    end
    on_intel do
      url "https://github.com/drjzlyan/dhi/releases/download/v0.8.0/dhi_linux_amd64.tar.gz"
      sha256 "529fd01cad5e140d149474430d28c1f35f03852db21395ae3870636b1ca508ab"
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
