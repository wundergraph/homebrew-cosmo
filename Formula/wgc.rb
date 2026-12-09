# typed: false
# frozen_string_literal: true

class Wgc < Formula
  desc "WunderGraph Cosmo CLI"
  homepage "https://cosmo-docs.wundergraph.com/cli/intro"
  url "https://registry.npmjs.org/wgc/-/wgc-0.136.3.tgz"
  sha256 "3de7eba4996025cba61c8ab996f0b12c71e0a8dee62d2551b832f1ba45fd0e40"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/wundergraph/homebrew-cosmo/releases/download/wgc-0.136.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ed725eec6cbd0dee8d06ea03f74324ac75b9da410a67c47e848aba7870d9b781"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bf3ffd95023424e7001fc370ad23e34c040ec8df142dee3b45772e4b6ddc56f9"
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
