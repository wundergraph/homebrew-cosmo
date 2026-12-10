# typed: false
# frozen_string_literal: true

class Wgc < Formula
  desc "WunderGraph Cosmo CLI"
  homepage "https://cosmo-docs.wundergraph.com/cli/intro"
  url "https://registry.npmjs.org/wgc/-/wgc-0.136.4.tgz"
  sha256 "7fd0cc3f316f2e49ef78444cfc5a939c931694b88a61babdf6ab8de7b6c15bfe"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/wundergraph/homebrew-cosmo/releases/download/wgc-0.136.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "e3614c47959d6bfd22d10a22c1a5c8e35b21d4cf032dde69863aa453ba58f574"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0541892370f55a260ce5c3054e4880a448c01df82c377b326a8d02046318a37e"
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
