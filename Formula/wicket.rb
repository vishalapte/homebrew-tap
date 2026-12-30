# wicket: archive a Gmail or Fastmail mailbox to local .eml files, read-only on the mailbox.
#
# It installs the release's wicket-<os>-<arch>.tar.gz, the same file wicket's install.sh
# installs: a relocatable CPython with wicket and its admin extra in it, so it needs no Python
# from Homebrew. A release changes the version in each `url`, and each `sha256` to the one in
# that release's wicket-<os>-<arch>.tar.gz.sha256 (wicket's `make dist` writes them). Intel
# Macs have no build yet.
class Wicket < Formula
  desc "Archive Gmail or Fastmail to local .eml files, read-only on the mailbox"
  homepage "https://github.com/vishalapte/wicket"
  license "MIT"

  # Homebrew reads a formula for every OS and CPU, so each needs a url. Intel Macs have no
  # build: they read the Apple-silicon one and the arch requirement refuses the install.
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/vishalapte/wicket/releases/download/v0.35.0/wicket-darwin-arm64.tar.gz"
      sha256 "98166dd05017d58587286fae2e0e1462180561561e0b94a3d81d5b4e57c43c75"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.35.0/wicket-darwin-arm64.tar.gz"
      sha256 "98166dd05017d58587286fae2e0e1462180561561e0b94a3d81d5b4e57c43c75"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vishalapte/wicket/releases/download/v0.35.0/wicket-linux-arm64.tar.gz"
      sha256 "f345c12c9326c8c9a1292b1e67bb10bec8c3d9c0ad1ca51c7adbbfe46a16af32"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.35.0/wicket-linux-amd64.tar.gz"
      sha256 "e9a50542c6233c1259786f582de8d675fad5c409802c1104b4a2bab06116b1be"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/wicket"
  end

  def caveats
    <<~EOS
      Set an account up (its folders, app password, mail folder and cron jobs):
        wicket init <your address> --provider <gmail|fastmail> --apply
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wicket --version")
  end
end
