class Kiri < Formula
  desc "Container runtime compatible with the Docker CLI, Compose and buildx"
  homepage "https://runkiri.com/"
  license all_of: ["Apache-2.0", "GPL-2.0-only"]

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :monterey

  on_arm do
    url "https://github.com/libracoder/kiri/releases/download/v0.3.4/Kiri-0.3.4-arm64.tar.gz"
    sha256 "9178d9fd11007ba68032990131f749f858ff1c67d35fe709a70b27911622a885"
  end

  on_intel do
    url "https://github.com/libracoder/kiri/releases/download/v0.3.4/Kiri-0.3.4-x86_64.tar.gz"
    sha256 "f92b9426fcd0a057de75b97dff46414f1d8ce2bdace2dddbb774381e61de4b8e"
  end

  conflicts_with because: "both install Kiri and manage the Kiri engine", cask: "kiri"

  def install
    # Homebrew enters Kiri.app, the archive's only top-level directory.
    (libexec/"Kiri.app").install "Contents"
    bin.install_symlink libexec/"Kiri.app/Contents/MacOS/kiri"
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
