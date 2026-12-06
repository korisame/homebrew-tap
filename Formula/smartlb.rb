class Smartlb < Formula
  desc "Native macOS multi-link load balancer, parallel Byte-Range downloader, and captive portal helper"
  homepage "https://github.com/korisame/smartlb-mac"
  url "https://github.com/korisame/smartlb-mac/releases/download/v5.0.0/smartlb-v5.0.0-macos-universal.tar.gz"
  version "5.0.0"
  sha256 "20d6a9710d85bdfca9208f453438b10b36b64ec33bb45db94785aa0a59bfd255"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "bin", "SmartLB.app", "menubar", "extensions", "integrations", "scripts", "README.md", "LICENSE"
    bin.install_symlink libexec/"bin/smartlbctl"
    bin.install_symlink libexec/"bin/smartlb-dl"
    bin.install_symlink libexec/"bin/smartlb-maintenance"
  end

  def caveats
    <<~EOS
      To install ~/Applications/SmartLB.app and start the LaunchAgents:
        smartlb-maintenance install

      Optional native route assertions (only if needed for multi-link drops):
        sudo smartlb-maintenance install-route-helper #{opt_libexec}/bin/smartlb-route-helper $(id -u)
    EOS
  end

  test do
    assert_match "5.0.0", shell_output("#{bin}/smartlbctl version")
  end
end
