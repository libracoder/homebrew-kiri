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
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.5/kiri-forge-0.1.5-darwin-arm64.tar.gz"
      sha256 "7f47453dc3544b4c196b80593ac5d3f06c535317b4cd9f3c8350543373684989"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.5/kiri-forge-0.1.5-darwin-x86_64.tar.gz"
      sha256 "a7f806c122d6bcb21792c7dfe909d5565369d09d282f4346b438ec9e229dbd53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.5/kiri-forge-0.1.5-linux-aarch64.tar.gz"
      sha256 "e7c4f36d61306305f35ec69d730461c57cbf2c12aa01c077c79af4c606166961"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.5/kiri-forge-0.1.5-linux-x86_64.tar.gz"
      sha256 "d04a71d509112e3a895ac457f072b9d32dcbcede8f0378c0c855fa122740c5f6"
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
