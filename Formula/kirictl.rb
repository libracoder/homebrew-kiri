class Kirictl < Formula
  desc "CLI for managing Kiri Linux clusters, nodes, and fleets"
  homepage "https://os.runkiri.com/"
  version "0.2.0-beta.3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.3/kirictl-v0.2.0-beta.3-darwin-arm64.tar.gz"
      sha256 "369a427a6f5b77cf3aae53a32085a46f9202af6f6443d323d17fc130222ea23a"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.3/kirictl-v0.2.0-beta.3-darwin-amd64.tar.gz"
      sha256 "17076871985972820caf80ab7404d2d09f4436b91441233f1ab8aef06055db8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.3/kirictl-v0.2.0-beta.3-linux-arm64.tar.gz"
      sha256 "1d0f008c71456ea46fb68d5ab5d57567882fc75bd40f5d9036ae97f700d0b0c6"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.3/kirictl-v0.2.0-beta.3-linux-amd64.tar.gz"
      sha256 "83a9019143d4fd0895ed3c5aeeb38ac89d22fc27ff1cd074e5c9477aeef80a5d"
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
