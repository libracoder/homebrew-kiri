class Kirictl < Formula
  desc "CLI for managing Kiri Linux machines and Kiri Fleet clusters"
  homepage "https://runkiri.com/kiri-linux/"
  version "0.2.0-beta.1"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.1/kirictl-v0.2.0-beta.1-darwin-arm64.tar.gz"
      sha256 "01fe298d8534b76e2ff217970a97cb3fcdec984764343c430ec9a3d4b04c4b31"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.1/kirictl-v0.2.0-beta.1-darwin-amd64.tar.gz"
      sha256 "701652bbe8b888bea507a3359a670cddc77a6e4bc8dcbcfcaf6879ee2ab4939c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.1/kirictl-v0.2.0-beta.1-linux-arm64.tar.gz"
      sha256 "c807de707dafa05ce45123bdcb9719b8372cd072cccd50e2f785e4d8d4e942a2"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.1/kirictl-v0.2.0-beta.1-linux-amd64.tar.gz"
      sha256 "52d7d77fd314fe6887f68e3390e756ac9f30c1eef6907a88f6e24676accbce2d"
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
