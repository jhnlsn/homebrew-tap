class Shenan < Formula
  desc "Securely share secrets using SSH keys"
  homepage "https://github.com/jhnlsn/shenan"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.1/shenan-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "210acb3ca3b6744fec3c93a33fb3b52e5ec6eb205e2df209f47c30c4a1268d05"
    end

    on_arm do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.1/shenan-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "f988809406df24f8b16664b7c8a146d9e800fbf714b2facf1dbd4decd64bdf85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.1/shenan-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c79dbbb3b00d19fb70e7c45f6af20c492d6db81e3dbf8267daaf6187c6973e9"
    end

    on_arm do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.1/shenan-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "372acf673c2f66ddb29cd26b6b849ca191c9a3fb11ddb6c53b46baa97c1bc526"
    end
  end

  def install
    bin.install "shenan"
  end

  test do
    assert_match "Usage: shenan", shell_output("#{bin}/shenan --help")
  end
end
