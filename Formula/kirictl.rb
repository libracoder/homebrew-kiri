class Kirictl < Formula
  desc "CLI for managing Kiri Linux clusters, nodes, and fleets"
  homepage "https://os.runkiri.com/"
  version "0.2.0-beta.6"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.6/kirictl-v0.2.0-beta.6-darwin-arm64.tar.gz"
      sha256 "715bfb8ec1d030580eea75e21dcbe47c84f200177cd377c54a116ccf25114361"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.6/kirictl-v0.2.0-beta.6-darwin-amd64.tar.gz"
      sha256 "e682775fb9f08856cbe9c6378123d2a6cf26af808e5acd0c881d6ddcffae2036"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.6/kirictl-v0.2.0-beta.6-linux-arm64.tar.gz"
      sha256 "5aebf3d0f626b61973d55d17f978cc843522e9a6ec918325e9be64d926d5fa37"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.6/kirictl-v0.2.0-beta.6-linux-amd64.tar.gz"
      sha256 "9a03c2e16aefcb46eb51f2faf601caa2d12ef4a8aad69030ea2934b81152e672"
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
