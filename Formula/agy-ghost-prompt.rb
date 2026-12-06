class AgyGhostPrompt < Formula
  desc "Codex/Claude-style Tab-to-accept ghost follow-up prompts for Google Antigravity on macOS"
  homepage "https://github.com/korisame/agy-ghost-prompt"
  url "https://github.com/korisame/agy-ghost-prompt/releases/download/v0.5.0/agy-ghost-prompt-v0.5.0-macos-universal.tar.gz"
  version "0.5.0"
  sha256 "03e0061343e727e607a25f058bb0db9ee3e39ac2b23a0d349e64a7603a8e2192"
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
    assert_match "0.5.0", shell_output("#{bin}/agy-ghost-prompt --version")
  end
end
