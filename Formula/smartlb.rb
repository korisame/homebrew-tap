class Smartlb < Formula
  desc "Native macOS multi-link load balancer, parallel Byte-Range downloader, and captive portal helper"
  homepage "https://github.com/korisame/smartlb-mac"
  url "https://github.com/korisame/smartlb-mac/releases/download/v4.1.2/smartlb-v4.1.2-macos-universal.tar.gz"
  version "4.1.2"
  sha256 "86e20b00c7d4480e67c6d2273d9042c7058b2175d8295f5ad0115b93202aaeaf"
  license "MIT"

  depends_on :macos

  def install
    libexec.install "bin", "SmartLB.app", "menubar", "README.md", "LICENSE"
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
    assert_match "4.1.0", shell_output("#{bin}/smartlbctl version")
  end
end
