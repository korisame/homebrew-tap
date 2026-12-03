class AgyGhostPrompt < Formula
  desc "Codex/Claude-style Tab-to-accept ghost follow-up prompts for Google Antigravity on macOS"
  homepage "https://github.com/korisame/agy-ghost-prompt"
  url "https://github.com/korisame/agy-ghost-prompt/releases/download/v0.4.1/agy-ghost-prompt-v0.4.1-macos-universal.tar.gz"
  version "0.4.1"
  sha256 "b12727951847ab52241c0fc8d038233e5fbb89857b752ec3ee49a60336e69d7f"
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
    assert_match "0.4.1", shell_output("#{bin}/agy-ghost-prompt --version")
  end
end
