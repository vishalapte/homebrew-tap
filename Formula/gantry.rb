# gantry: one set of agent instructions, permissions and hooks for Claude Code, Codex and Pi.
#
# gantry's repo is private and has no release tags yet, so this formula installs main over SSH:
# `brew install --HEAD vishalapte/tap/gantry`. The download uses your own SSH key, so only
# people with read access to github.com/vishalapte/gantry can install it.
class Gantry < Formula
  desc "Agent instructions, permissions and hooks for Claude Code, Codex and Pi"
  homepage "https://github.com/vishalapte/gantry"
  license "MIT"
  head "ssh://git@github.com/vishalapte/gantry.git", branch: "main", using: :git

  depends_on "python@3.14"

  def install
    libexec.install Dir["*"]
    (bin/"gantry-install").write <<~SH
      #!/bin/sh
      exec "#{libexec}/install" "$@"
    SH
  end

  def caveats
    <<~EOS
      A formula cannot write to your home folder, so gantry is not wired in yet. Run:
        gantry-install --agent <name> --dry-run
        gantry-install --agent <name>
      It writes ~/.gantry, ~/.claude, ~/.codex and ~/.pi/agent, as ./install does.
    EOS
  end

  test do
    assert_predicate libexec/"install", :executable?
  end
end
