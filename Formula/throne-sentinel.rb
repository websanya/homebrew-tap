class ThroneSentinel < Formula
  desc "Fail-closed OS firewall guard, menu-bar controller, and updater for Throne"
  homepage "https://websanya.github.io/throne-sentinel/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.4/throne-sentinel-v0.4.4-macos-arm64-brew.tar.gz"
      sha256 "088cb61e1efa8d10a6a7d2d04b496c8b25b7bd83c99e4f6b034e9b35da8505e5"
    end
    on_intel do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.4/throne-sentinel-v0.4.4-macos-amd64-brew.tar.gz"
      sha256 "bf8b847118176a2399097046122e4ec287db13506cd397c15036e5ab10fd2031"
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
