class Kiri < Formula
  desc "Container runtime compatible with the Docker CLI, Compose and buildx"
  homepage "https://runkiri.com/"
  license all_of: ["Apache-2.0", "GPL-2.0-only"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :monterey

  on_macos do
    on_arm do
      url "https://github.com/libracoder/kiri/releases/download/v0.4.0/Kiri-0.4.0-arm64.tar.gz"
      sha256 "752dbd00ba76a8d1566a7c15b15c6d8429328b01dc1a8753c1acb82683f953e4"
    end

    on_intel do
      url "https://github.com/libracoder/kiri/releases/download/v0.4.0/Kiri-0.4.0-x86_64.tar.gz"
      sha256 "969f5594f33217c14dc4949f128f188a32809bc8cc50d1dbccf18b1dc77c81ab"
    end
  end

  conflicts_with because: "both install Kiri and manage the Kiri engine", cask: "kiri"

  def install
    libexec.install "Kiri.app"
    bin.install_symlink libexec/"Kiri.app/Contents/MacOS/kiri"
    bin.install_symlink libexec/"Kiri.app/Contents/MacOS/kiri" => "kbx"
  end

  service do
    run [opt_bin/"kiri", "daemon"]
    keep_alive true
    process_type :interactive
    log_path var/"log/kiri.log"
    error_log_path var/"log/kiri.log"
  end

  def caveats
    <<~EOS
      Start the Kiri engine in the background and set up the `kiri` Docker context:
        brew services start kiri
        kiri setup --use --no-agent

      Before uninstalling, run `kiri setup --uninstall` to remove Kiri's Docker
      context, CLI links and shell profile configuration.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kiri --version")
  end
end
