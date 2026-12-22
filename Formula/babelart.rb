class Babelart < Formula
  desc "Turn images into search queries that draw them in the Library of Babel"
  homepage "https://github.com/mpyw/babelart"
  license "MIT"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/mpyw/babelart/releases/download/v0.2.0/babelart_0.2.0_darwin_arm64.tar.gz"
      sha256 "751d6b1027509b2589dec9a0ee7883e1c7fbd596f768012b402f5adace6d7172"
    end
    on_intel do
      url "https://github.com/mpyw/babelart/releases/download/v0.2.0/babelart_0.2.0_darwin_amd64.tar.gz"
      sha256 "c2cf15140d23a3ebf20a7a7b2e1161b2be2f58431360931796ee0b3cd131ca6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mpyw/babelart/releases/download/v0.2.0/babelart_0.2.0_linux_arm64.tar.gz"
      sha256 "accc27dc57a230d9630b92be0c74c32ae87387ec44060f29c343fbaa55ab97ba"
    end
    on_intel do
      url "https://github.com/mpyw/babelart/releases/download/v0.2.0/babelart_0.2.0_linux_amd64.tar.gz"
      sha256 "2b3bfd78fbe78dd9fe7e80033b6753d6cc82f80fa1126de944f8845a596764f6"
    end
  end

  def install
    bin.install "babelart"
  end

  test do
    system bin/"babelart", "--version"
  end
end
