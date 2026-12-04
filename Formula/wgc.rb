# typed: false
# frozen_string_literal: true

class Wgc < Formula
  desc "WunderGraph Cosmo CLI"
  homepage "https://cosmo-docs.wundergraph.com/cli/intro"
  url "https://registry.npmjs.org/wgc/-/wgc-0.136.2.tgz"
  sha256 "07c4def44de9b8a4a584ccb05b42a29db0cc8009fa5f7530e8aae0b376e8f6e4"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/wundergraph/homebrew-cosmo/releases/download/wgc-0.136.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "80e6069d188752e1211161bfaec652b6cb9cdccf9e6cf78e92bfebf4c51735eb"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "42a3f1354fc15fd06688ab7357c513aa7ae63475aa0ce809d4b25a8ad4d160f8"
  end

  depends_on "node@24"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  def caveats
    <<~EOS
      Documentation is available at:
        https://cosmo-docs.wundergraph.com/cli/intro
    EOS
  end

  test do
    assert_match "Usage: wgc", shell_output("#{bin}/wgc --help")
    assert_match version.to_s, shell_output("#{bin}/wgc --version")
  end
end
