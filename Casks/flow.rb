cask "flow" do
  version "2.8.0"
  sha256 "c2b6886de8693f077dbfffc243dc1fd3415d0173ff34114308c74ecb4f4e07d9"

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
