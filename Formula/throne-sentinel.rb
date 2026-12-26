class ThroneSentinel < Formula
  desc "Fail-closed OS firewall guard, menu-bar controller, and updater for Throne"
  homepage "https://websanya.github.io/throne-sentinel/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.2/throne-sentinel-v0.4.2-macos-arm64-brew.tar.gz"
      sha256 "80e5c5c2d902365be772ee83b919834b4fe45da25582bc80f450ed4a242b48d3"
    end
    on_intel do
      url "https://github.com/websanya/throne-sentinel/releases/download/v0.4.2/throne-sentinel-v0.4.2-macos-amd64-brew.tar.gz"
      sha256 "c746cc13ac853f8063ec1f4832dee92d66f85c47847d86d6894ef83455738860"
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
