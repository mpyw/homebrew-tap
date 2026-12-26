class Suve < Formula
  desc "Git-like CLI/GUI for AWS Parameter Store and Secrets Manager"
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
      url "https://github.com/mpyw/suve/releases/download/v1.12.0/suve_1.12.0_linux_arm64.tar.gz"
      sha256 "395b4ce859ae0713a2fccae82c091a42709ca995924e42ee036542e6731bc992"
    end
    on_intel do
      url "https://github.com/mpyw/suve/releases/download/v1.12.0/suve_1.12.0_linux_amd64.tar.gz"
      sha256 "2990e685a37e07203fa7ed9508ff015844cfcdeb65fbf94627d0cba15d66e0b9"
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
