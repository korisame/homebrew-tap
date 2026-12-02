class AgyGhostPrompt < Formula
  desc "Codex/Claude-style Tab-to-accept ghost follow-up prompts for Google Antigravity on macOS"
  homepage "https://github.com/korisame/agy-ghost-prompt"
  url "https://github.com/korisame/agy-ghost-prompt/releases/download/v0.3.0/agy-ghost-prompt-v0.3.0-macos-universal.tar.gz"
  version "0.3.0"
  sha256 "d3af43b5d5eaa53f28a2c2503efe74057f2538cc03a32bb9f38ca070828790ca"
  license "MIT"

  depends_on :macos

  def install
    bin.install "agy-ghost-prompt"
  end

  def caveats
    <<~EOS
      To complete setup (package ~/Applications/AgyGhostPrompt.app, register
      Antigravity Stop/PreInvocation hooks, and start the LaunchAgent):
        agy-ghost-prompt install

      Then enable AgyGhostPrompt in:
        System Settings -> Privacy & Security -> Accessibility
    EOS
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/agy-ghost-prompt --version")
  end
end
