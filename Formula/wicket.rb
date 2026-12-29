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
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.1/wicket-darwin-arm64.tar.gz"
      sha256 "670803ea7cd84955c880ae541a8ea3475878e94c5d19fe3af2c823ced7129e7b"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.1/wicket-darwin-arm64.tar.gz"
      sha256 "670803ea7cd84955c880ae541a8ea3475878e94c5d19fe3af2c823ced7129e7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.1/wicket-linux-arm64.tar.gz"
      sha256 "4aa7e00c6ff075f167aeccf7df3761771ba762dec7f0f4439648f8a65bc11efe"
    end
    on_intel do
      url "https://github.com/vishalapte/wicket/releases/download/v0.32.1/wicket-linux-amd64.tar.gz"
      sha256 "2d9348464aa8d6933e403075aa11bd2a4abe29ea608b63652c18209ebf2c8e68"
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
