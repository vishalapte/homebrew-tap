# wicket: archive a Gmail or Fastmail mailbox to local .eml files, read-only on the mailbox.
#
# Interim: this builds the tagged source with Homebrew's Python. When wicket's releases carry
# per-OS tarballs (`make dist`), this formula installs those instead, the same files install.sh
# installs.
class Wicket < Formula
  include Language::Python::Virtualenv

  desc "Archive Gmail or Fastmail to local .eml files, read-only on the mailbox"
  homepage "https://github.com/vishalapte/wicket"
  url "https://github.com/vishalapte/wicket/archive/refs/tags/v0.28.0.tar.gz"
  sha256 "339e3d77c4837a5e363fb5a6ae2b248cdf2eead7c2071f3061302417e075780d"
  license "MIT"
  head "https://github.com/vishalapte/wicket.git", branch: "main"

  depends_on "python-setuptools" => :build
  depends_on "python@3.14"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wicket --version")
  end
end
