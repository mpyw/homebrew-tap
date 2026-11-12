class SuveCli < Formula
  desc "Git-like CLI for AWS Parameter Store and Secrets Manager (CLI-only)"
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
      url "https://github.com/mpyw/suve/releases/download/v1.11.0/suve-cli_1.11.0_linux_arm64.tar.gz"
      sha256 "e30eb989e8e449e27a97afbc62a94734bb705335e2a551847487ce3ee45ad87b"
    end
    on_intel do
      url "https://github.com/mpyw/suve/releases/download/v1.11.0/suve-cli_1.11.0_linux_amd64.tar.gz"
      sha256 "801c7704455acc2910abd804fe0ede93dbd6f2926c9a4a6953907fffc3abd3e5"
    end
  end

  conflicts_with "suve", because: "both install a `suve` binary"

  def install
    # Linux uses CLI-only binary (named suve-cli), macOS uses full binary (named suve)
    if File.exist?("suve-cli")
      bin.install "suve-cli" => "suve"
    else
      bin.install "suve"
    end
  end

  test do
    system bin/"suve", "--version"
  end
end
