# typed: false
# frozen_string_literal: true

class Wgc < Formula
  desc "WunderGraph Cosmo CLI"
  homepage "https://cosmo-docs.wundergraph.com/cli/intro"
  url "https://registry.npmjs.org/wgc/-/wgc-0.136.6.tgz"
  sha256 "799736247c2e7e73a3d3644540340512a4df8c674101fc70edcdcff5486b5249"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/wundergraph/homebrew-cosmo/releases/download/wgc-0.136.6"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "310d4b4acaf1144b54474e28e0322f50193d62aa88f323ae1011a9b05bfa452a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7ddf8740981f93b5350de4700580f6d98cd1553a62748c9c8ade0a06b9f78468"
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
