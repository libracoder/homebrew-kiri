class KiriForge < Formula
  desc "Container image builder for Dockerfiles, with no daemon"
  homepage "https://runkiri.com/forge/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.6/kiri-forge-0.1.6-darwin-arm64.tar.gz"
      sha256 "aef0909a41c80cea831b45bddeb4a225d86a131e698d4c0d475d1ee10433f456"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.6/kiri-forge-0.1.6-darwin-x86_64.tar.gz"
      sha256 "319ae72f92aea0b1c88bf73733fa80dcacc2a5ce2156525c1bf0e969cd28971d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.6/kiri-forge-0.1.6-linux-aarch64.tar.gz"
      sha256 "04c97aedc68c94183b2f645bde1f6a26cec7d0949ee116553a7cceac53d3acfe"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.6/kiri-forge-0.1.6-linux-x86_64.tar.gz"
      sha256 "fbfc17155766f38ad2f2769f1d87618e65c68352dad9b02bc264d495ed25ab87"
    end
  end

  def install
    bin.install "kiri-forge"
    # `kfg` is the command people type. A release that does not hold it yet
    # gets it as a link to `kiri-forge`, which is the same program.
    if File.exist?("kfg")
      bin.install "kfg"
    else
      bin.install_symlink "kiri-forge" => "kfg"
    end
  end

  def caveats
    <<~EOS
      The command is `kfg`. `kiri-forge` is the same program under its long name.
      On macOS, a Dockerfile with a RUN step needs a Linux engine: Kiri, or Docker.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kfg --version")
    assert_match version.to_s, shell_output("#{bin}/kiri-forge --version")
  end
end
