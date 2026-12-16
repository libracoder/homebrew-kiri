class Kirictl < Formula
  desc "CLI for managing Kiri Linux clusters, nodes, and fleets"
  homepage "https://os.runkiri.com/"
  version "0.2.0-beta.4"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.4/kirictl-v0.2.0-beta.4-darwin-arm64.tar.gz"
      sha256 "3e9c889e60c0a87a8829e456244c50487965d869f2f165923bcc19f422f9fd0d"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.4/kirictl-v0.2.0-beta.4-darwin-amd64.tar.gz"
      sha256 "28ca5fdf4a7d95286ff19d96bd0948bdad064870daf82ee17305eb2bf9bce3cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.4/kirictl-v0.2.0-beta.4-linux-arm64.tar.gz"
      sha256 "8639b4de24328e1b1a95f374cf96ffc4a25d61fdc64ba7f82d78eedffea6aa76"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.4/kirictl-v0.2.0-beta.4-linux-amd64.tar.gz"
      sha256 "104891da74a39c56cdfa901470855f53a52550b1bf1038008d2a1f7e1fecb701"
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
