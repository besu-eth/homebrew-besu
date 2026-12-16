class Besu < Formula
  desc "hyperledger besu ethereum client"
  homepage "https://github.com/hyperledger/besu"
  url "https://github.com/hyperledger/besu/releases/download/26.11.2/besu-26.11.2.zip"
  # update with: ./updateBesu.sh <new-version>
  sha256 "52476abec0d4c3c6421262d6d6c7b9df038bcaeb46b40456e0a85ac182ce8efd"

  depends_on "openjdk" => "21+"

  def install
    prefix.install "lib"
    bin.install "bin/besu"
    bin.install "bin/evmtool"
  end

  test do
    system "#{bin}/besu" "--version"
  end
end
