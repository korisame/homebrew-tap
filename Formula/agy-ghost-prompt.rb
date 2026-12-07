class AgyGhostPrompt < Formula
  desc "Codex/Claude-style Tab-to-accept ghost follow-up prompts for Google Antigravity on macOS"
  homepage "https://github.com/korisame/agy-ghost-prompt"
  url "https://github.com/korisame/agy-ghost-prompt/releases/download/v0.6.0/agy-ghost-prompt-v0.6.0-macos-universal.tar.gz"
  version "0.6.0"
  sha256 "6c29860832e6c701c33750aab7bda420b1e1c2b0b790a1bec35045d71856c283"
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
    assert_match "0.6.0", shell_output("#{bin}/agy-ghost-prompt --version")
  end
end
