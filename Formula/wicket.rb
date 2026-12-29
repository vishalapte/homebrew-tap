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
      url "https://github.com/vishalapte/wicket/releases/download/v0.31.0/wicket-darwin-arm64.tar.gz"
      sha256 "948717e7a7db19fae368dc1b20fbe8efeb3b10f7ad2dfe59059519635f26ad3c"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.31.0/wicket-darwin-arm64.tar.gz"
      sha256 "948717e7a7db19fae368dc1b20fbe8efeb3b10f7ad2dfe59059519635f26ad3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vishalapte/wicket/releases/download/v0.31.0/wicket-linux-arm64.tar.gz"
      sha256 "abce2677a4e2b7f43540c40dad312ad530ae661f2b7618a206cd5236177e11a3"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.31.0/wicket-linux-amd64.tar.gz"
      sha256 "8caea7d01b6923d0718140cbe1aa40a57e696067ccd77a514ded891221ffff3f"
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
