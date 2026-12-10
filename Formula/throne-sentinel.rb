class ThroneSentinel < Formula
  desc "Fail-closed OS firewall guard, menu-bar controller, and updater for Throne"
  homepage "https://websanya.github.io/throne-sentinel/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.0/throne-sentinel-v0.4.0-macos-arm64-brew.tar.gz"
      sha256 "820fbfd690a496f11a28653790f62941676cdf737398e7017b2c158cd13d63bd"
    end
    on_intel do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.0/throne-sentinel-v0.4.0-macos-amd64-brew.tar.gz"
      sha256 "2db326662d9b94f24dbc7d75e01d95d0b85b937b112b7c1512d122729e810767"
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
