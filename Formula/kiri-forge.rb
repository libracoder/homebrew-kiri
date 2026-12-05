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
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.4/kiri-forge-0.1.4-darwin-arm64.tar.gz"
      sha256 "165f2f1ce231ff1d5b5b41cb7f545fc46b417d1932edfef017d97baaf693babb"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.4/kiri-forge-0.1.4-darwin-x86_64.tar.gz"
      sha256 "c26a2b59da5f1ebb45e26648ba55a82e9783d71b4908d95af270bc7ff0beb62c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.4/kiri-forge-0.1.4-linux-aarch64.tar.gz"
      sha256 "6f6cfd22c97f53ddaf7e52d64d765a6a219a7e4497539485735d468e86b85ae6"
    end

    on_intel do
      url "https://github.com/libracoder/kiri-forge/releases/download/v0.1.4/kiri-forge-0.1.4-linux-x86_64.tar.gz"
      sha256 "ead2355e6aaff50cf865ee303e936d46a908bade1dd0c99baa9f0c722ea84e50"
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
