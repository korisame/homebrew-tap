cask "flow" do
  version "2.11.2"
  sha256 "2d37f99a6d1398b1023c8411b1f524ac7e58e5a9dae60af06990a486d9b0d84a"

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
