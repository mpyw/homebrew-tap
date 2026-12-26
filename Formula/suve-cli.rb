class SuveCli < Formula
  desc "Git-like CLI for AWS Parameter Store and Secrets Manager (CLI-only)"
  homepage "https://github.com/mpyw/suve"
  license "MIT"
  version "1.12.0"

  on_macos do
    on_arm do
      url "https://github.com/mpyw/suve/releases/download/v1.12.0/suve_1.12.0_darwin_arm64.tar.gz"
      sha256 "bae038aae9d94acff7b7c0e2f9e8b2ab3129d8e67bc2deafe1ca84d226915dc4"
    end
    on_intel do
      url "https://github.com/mpyw/suve/releases/download/v1.12.0/suve_1.12.0_darwin_amd64.tar.gz"
      sha256 "5086a513f7bcc25e6b28b0470e4e9f68b8f017ae32c7a5eada1a94dff543ea1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpyw/suve/releases/download/v1.12.0/suve-cli_1.12.0_linux_arm64.tar.gz"
      sha256 "8a60251fdfd727e31058ff401e2d70dba3788168c1f30a21b65939aa0a55f66c"
    end
    on_intel do
      url "https://github.com/mpyw/suve/releases/download/v1.12.0/suve-cli_1.12.0_linux_amd64.tar.gz"
      sha256 "7d2ecc7f83b559bfbf86138b9f2cfee973a32daf8ec2051073fa8eb095c8c55c"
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
