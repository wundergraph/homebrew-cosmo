# typed: false
# frozen_string_literal: true

class Wgc < Formula
  desc "WunderGraph Cosmo CLI"
  homepage "https://cosmo-docs.wundergraph.com/cli/intro"
  url "https://registry.npmjs.org/wgc/-/wgc-0.136.5.tgz"
  sha256 "ef26ea115c04e07c3fb25426caafebdcd02608d9a74f999ce465d8d9aab96c05"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/wundergraph/homebrew-cosmo/releases/download/wgc-0.136.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "93443db7c3bccfc539b451e2a67ae0a8e4a4c418f43e9333cb099cae2102bf60"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "54205d66e33c45532ea5ea7911dab50d6d8f0afcbaa711b383c7f591bb79f60f"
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
