class Kirictl < Formula
  desc "CLI for managing Kiri Linux clusters, nodes, and fleets"
  homepage "https://runkiri.com/kiri-linux/"
  version "0.2.0-beta.2"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.2/kirictl-v0.2.0-beta.2-darwin-arm64.tar.gz"
      sha256 "b5d3d5524642cf1a825bd08f8d677816a40f34b2616fe125b714e9948d7a4a42"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.2/kirictl-v0.2.0-beta.2-darwin-amd64.tar.gz"
      sha256 "e46f04896223bbc69a9fe2947bbfbb063a2cb0b21f4834ad5b8ecda80a6418ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.2/kirictl-v0.2.0-beta.2-linux-arm64.tar.gz"
      sha256 "39a1dc517f8db67d616de2eac62348fbbe0225e2ea65948528356283af2fa3a6"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.2/kirictl-v0.2.0-beta.2-linux-amd64.tar.gz"
      sha256 "a84ca2d4e8f01bde53641e8113f5b69fbb949277b020aed9471623dcf93616e1"
    end
  end

  def install
    bin.install "kirictl"
    bin.install_symlink "kirictl" => "kiri-node"
  end

  test do
    assert_match "kirictl", shell_output("#{bin}/kirictl --help")
    assert_match "kirictl", shell_output("#{bin}/kiri-node --help")
  end
end
