class Karta < Formula
  desc "Always-on personal agent you talk to on Telegram"
  homepage "https://github.com/drjzlyan/karta"
  version "0.1.0"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/drjzlyan/karta/releases/download/v0.1.0/karta-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "b4cc60bdc1ded818d02a8df6e7aed5e03795e76d283c1244bb953da1572f58ec"
  end
  on_intel do
    url "https://github.com/drjzlyan/karta/releases/download/v0.1.0/karta-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "3cb7cba6857137fe50ca49c40665e43dc98c8fcf8d445405fe49b6ce22da9f64"
  end

  def install
    bin.install "karta"
  end

  def caveats
    "Run `karta onboard` to set everything up."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/karta --version")
  end
end
