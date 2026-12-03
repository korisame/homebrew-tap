cask "flow" do
  version "2.11.1"
  sha256 "caad7e240fc975d42a0f326b1eca549fdf899a15fd6adf404fd15fa13e2c3913"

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
