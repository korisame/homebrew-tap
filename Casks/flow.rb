cask "flow" do
  version "3.0.5"
  sha256 "e9feffbcff8125745100900147c95ec545b38a8a0bd0e97726c62f6096ed39b3"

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
