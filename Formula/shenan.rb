class Shenan < Formula
  desc "Securely share secrets using SSH keys"
  homepage "https://github.com/jhnlsn/shenan"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.0/shenan-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "5d78635683e73f5a747d93d1f1df553a5014fd837dfa94e8caa423b7ae07cb6c"
    end

    on_arm do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.0/shenan-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "ad3722c8053d47cc82f19b3d2012c8367b746e491d9a4aca3b026834f4c692cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.0/shenan-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4e7fae7690d157a97cbc669acf9973b5cbb82a2b372f3eb6a94f4ecebb6cbbb"
    end

    on_arm do
      url "https://github.com/jhnlsn/shenan/releases/download/v0.1.0/shenan-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0552180e43989deefe8a6ab9311521b7e77f46f58e8b23d9ecc898f35b074287"
    end
  end

  def install
    bin.install "shenan"
  end
end
