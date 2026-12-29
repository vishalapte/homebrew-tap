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
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.0/wicket-darwin-arm64.tar.gz"
      sha256 "78f24f345fd24db71be4173ac0435b23fead81c4dedf682fd117993a2ccae75b"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.0/wicket-darwin-arm64.tar.gz"
      sha256 "78f24f345fd24db71be4173ac0435b23fead81c4dedf682fd117993a2ccae75b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.0/wicket-linux-arm64.tar.gz"
      sha256 "145a09426f9fa185268052b0ea1f525c4ce9e84a36b9610f37e1ac0f8dc059d7"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.0/wicket-linux-amd64.tar.gz"
      sha256 "19e2bb85640778769ee5deac42c05e52c6401aa93e92ca22ed285a9826965009"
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
