class Besu < Formula
  desc "hyperledger besu ethereum client"
  homepage "https://github.com/hyperledger/besu"
  url "https://github.com/hyperledger/besu/releases/download/26.12.0/besu-26.12.0.zip"
  # update with: ./updateBesu.sh <new-version>
  sha256 "4db9db83da0c53cbf470a2a90938813876839d6135ac13e57d470d986dc4d27f"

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
