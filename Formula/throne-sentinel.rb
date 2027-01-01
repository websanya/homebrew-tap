class ThroneSentinel < Formula
  desc "Fail-closed OS firewall guard, menu-bar controller, and updater for Throne"
  homepage "https://websanya.github.io/throne-sentinel/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.7/throne-sentinel-v0.4.7-macos-arm64-brew.tar.gz"
      sha256 "95787a6fdb8a68d21a155e6431f621dab84f4c10c5fb8eaf176df44fbe3fb0f0"
    end
    on_intel do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.7/throne-sentinel-v0.4.7-macos-amd64-brew.tar.gz"
      sha256 "1007534643cfbacf8b3f44f4e247807db803fd2da3731dfa35b2092995dae113"
    end
  end

  def install
    bin.install "throne-sentinel", "throne-sentineld", "throne-sentinel-tray"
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
