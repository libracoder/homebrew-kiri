class Kirictl < Formula
  desc "CLI for managing Kiri Linux clusters, nodes, and fleets"
  homepage "https://os.runkiri.com/"
  version "0.2.0-beta.5"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.5/kirictl-v0.2.0-beta.5-darwin-arm64.tar.gz"
      sha256 "70195c7ac09c2e53ecb8eb879ce4140c0e10f4275251c7a201cbbe0cae7328b6"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.5/kirictl-v0.2.0-beta.5-darwin-amd64.tar.gz"
      sha256 "10327927490823133eef089bfff0d0ee84951d3990fa5356c2010621ac77b0a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.5/kirictl-v0.2.0-beta.5-linux-arm64.tar.gz"
      sha256 "43426ba365225279993400a0a3d0d06a1f37ec5961580f66d3e400fd59092157"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-linux/releases/download/v0.2.0-beta.5/kirictl-v0.2.0-beta.5-linux-amd64.tar.gz"
      sha256 "4b1455a26f1e96d547aba7357523627c3046956f5ec299383a3dcaf20ab5fdb6"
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
