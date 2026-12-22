class Babelart < Formula
  desc "Turn images into search queries that draw them in the Library of Babel"
  homepage "https://github.com/mpyw/babelart"
  license "MIT"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/mpyw/babelart/releases/download/v0.1.0/babelart_0.1.0_darwin_arm64.tar.gz"
      sha256 "8d04360d855fc89790b150d4a8bba47415f3be5e64c35e1c7c726274b976ff0a"
    end
    on_intel do
      url "https://github.com/mpyw/babelart/releases/download/v0.1.0/babelart_0.1.0_darwin_amd64.tar.gz"
      sha256 "6fe27690bff0d2f69d4c46bd0cf2255629b0940e51afaa5bf08dd4dea5c17c29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpyw/babelart/releases/download/v0.1.0/babelart_0.1.0_linux_arm64.tar.gz"
      sha256 "103abce53b976a90f4841034dc6c1266b58c4a272b304dcd5bed93bee68628e9"
    end
    on_intel do
      url "https://github.com/mpyw/babelart/releases/download/v0.1.0/babelart_0.1.0_linux_amd64.tar.gz"
      sha256 "b877002cb431d3a85770c90ac8080229a023baa35b30bcdecb698fcd95fc0459"
    end
  end

  def install
    bin.install "babelart"
  end

  test do
    system bin/"babelart", "--version"
  end
end
