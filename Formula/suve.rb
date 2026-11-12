class Suve < Formula
  desc "Git-like CLI/GUI for AWS Parameter Store and Secrets Manager"
  homepage "https://github.com/mpyw/suve"
  license "MIT"
  version "1.11.0"

  on_macos do
    on_arm do
      url "https://github.com/mpyw/suve/releases/download/v1.11.0/suve_1.11.0_darwin_arm64.tar.gz"
      sha256 "08fdfd41f9a79c8285a0eefb39a2601a263fd5984409a82e0e4f38a205376c18"
    end
    on_intel do
      url "https://github.com/mpyw/suve/releases/download/v1.11.0/suve_1.11.0_darwin_amd64.tar.gz"
      sha256 "8b68ee5155e608ca1dadebbcecba3e93c10a7df94395a080f4cce71bbc140662"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpyw/suve/releases/download/v1.11.0/suve_1.11.0_linux_arm64.tar.gz"
      sha256 "5f62c1a399444f70f10494faa11994da5f751793bc2c9246a722f24ff29093cb"
    end
    on_intel do
      url "https://github.com/mpyw/suve/releases/download/v1.11.0/suve_1.11.0_linux_amd64.tar.gz"
      sha256 "75ff854ad6a45ea96926a1fb8c786871aee2e258ec39ea63c3cc779d3492a4ba"
    end

    depends_on "gtk+3"
    depends_on "webkitgtk"
  end

  conflicts_with "suve-cli", because: "both install a `suve` binary"

  def install
    bin.install "suve"
  end

  def caveats
    on_linux do
      <<~EOS
        This formula installs the GUI version which requires GTK4 and webkitgtk-6.0.
        If you only need CLI functionality, install suve-cli instead:
          brew install mpyw/tap/suve-cli
      EOS
    end
  end

  test do
    system bin/"suve", "--version"
  end
end
