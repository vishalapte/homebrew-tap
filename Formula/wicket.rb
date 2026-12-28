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
      url "https://github.com/vishalapte/wicket/releases/download/v0.30.0/wicket-darwin-arm64.tar.gz"
      sha256 "d6715ab8e913230619c8166ba0a8fd56477e799e28057fdcc1e4887204456a91"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.30.0/wicket-darwin-arm64.tar.gz"
      sha256 "d6715ab8e913230619c8166ba0a8fd56477e799e28057fdcc1e4887204456a91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vishalapte/wicket/releases/download/v0.30.0/wicket-linux-arm64.tar.gz"
      sha256 "abe213ba145020b70af7d31c87746224f3ee8aa8a080f6fac56e3a3a6fec6e2f"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.30.0/wicket-linux-amd64.tar.gz"
      sha256 "a782294671f9f86d960eeb1e65145f9ebdea63a1863b62a853559457df7e55c5"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/wicket"
  end

  def caveats
    <<~EOS
      Set an account up (its folders, app password, store and cron jobs):
        wicket init <your address> --provider <gmail|fastmail> --apply
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wicket --version")
  end
end
