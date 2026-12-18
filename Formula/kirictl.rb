class Kirictl < Formula
  desc "CLI for managing Kiri Linux clusters, nodes, and fleets"
  homepage "https://os.runkiri.com/"
  version "0.3.0-alpha.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.3.0-alpha.1/kirictl-v0.3.0-alpha.1-darwin-arm64.tar.gz"
      sha256 "627f22a835db3f27944c0153301831671874b4d982c0aa85cd70b066988fd99f"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.3.0-alpha.1/kirictl-v0.3.0-alpha.1-darwin-amd64.tar.gz"
      sha256 "47c64f1689d5fd2b7fe513c412f367eb5258cb6779eb3b40b08ffa0867bb93db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.3.0-alpha.1/kirictl-v0.3.0-alpha.1-linux-arm64.tar.gz"
      sha256 "2729fea8fcdc248f2ebdd1fe7c0faacfae4a37b965fa12dbce0a67b819287a6b"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.3.0-alpha.1/kirictl-v0.3.0-alpha.1-linux-amd64.tar.gz"
      sha256 "4c4ff90c84d5457ef25cb240ce855deaf0fb100fd6eb1204c8dafc398e1dc4d0"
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
