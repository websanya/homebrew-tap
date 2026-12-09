class ThroneSentinel < Formula
  desc "Fail-closed OS firewall guard, menu-bar controller, and updater for Throne"
  homepage "https://github.com/websanya/throne-sentinel"
  url "https://github.com/websanya/throne-sentinel/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6667ead9f8c06297f58623c293ec2d5e88483d487af48f386f9794f6e92cfbfc"
  license "MIT"

  depends_on "cmake" => :build
  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "build", "--release", "--locked", "--workspace"
    system "cargo", "build", "--release", "--locked", "-p", "sentinel-cli", "--features", "packaged"

    bin.install "target/release/throne-sentinel"
    bin.install "target/release/throne-sentineld"
    bin.install "target/release/throne-sentinel-tray"
    pkgshare.install "config.example.toml"
  end

  def caveats
    <<~EOS
      Sample configuration was installed to:
        #{opt_pkgshare}/config.example.toml

      To install and verify the privileged PF fallback guard daemon:
        sudo #{opt_bin}/throne-sentinel install --with-headless
        sudo #{opt_bin}/throne-sentinel verify

      To stop daemons and return to DIRECT internet at any time:
        sudo #{opt_bin}/throne-sentinel stop

      To uninstall daemons, LaunchAgent, and PF anchors:
        sudo #{opt_bin}/throne-sentinel uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/throne-sentinel --version")
    assert_match "block drop out quick all", shell_output("#{bin}/throne-sentineld --print-rules")
  end
end
