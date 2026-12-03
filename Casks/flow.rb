cask "flow" do
  version "2.9.0"
  sha256 "266154938e39776d3fe18eb547c38886e6fd433b2ee477e1924d19236b143105"

  url "https://github.com/korisame/Flow/releases/download/v#{version}/Flow-#{version}-arm64.dmg"
  name "Flow"
  desc "Offline macOS voice dictation powered by CoreML and Apple Neural Engine"
  homepage "https://github.com/korisame/Flow"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "FlowSwift.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/FlowSwift.app"],
                   must_succeed: false,
                   sudo: false
  end

  zap trash: [
    "~/.flow",
    "~/Library/Application Support/FlowSwift",
    "~/Library/LaunchAgents/com.shaun.flow.manual.plist",
  ]
end
