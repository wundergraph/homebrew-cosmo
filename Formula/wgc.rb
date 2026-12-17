# typed: false
# frozen_string_literal: true

class Wgc < Formula
  desc "WunderGraph Cosmo CLI"
  homepage "https://cosmo-docs.wundergraph.com/cli/intro"
  version "0.137.0"
  license "Apache-2.0"

  release = "https://github.com/wundergraph/cosmo/releases/download/wgc@#{version}"

  on_macos do
    on_arm do
      url "#{release}/wgc-darwin-arm64.gz"
      sha256 "2e7a47015df13e7c4fc0b310cf772dd2a8179be3ffd498bf1eea27a49b1feb44"
    end
    on_intel do
      url "#{release}/wgc-darwin-x64.gz"
      sha256 "0b8dc34a389605a202d3369cce0f51293d99a2f79ea6dd0e5fa32ad4b7539db7"
    end
  end

  on_linux do
    on_arm do
      url "#{release}/wgc-linux-arm64.gz"
      sha256 "8263e7cf37cebe630dc3aae55e4e1503cc0084fe5654308805809d8f0c949d57"
    end
    on_intel do
      url "#{release}/wgc-linux-x64.gz"
      sha256 "48ad60715ea95ce83b7cd67b7fe26080c09502f01506408f8e89e904b69740a7"
    end
  end

  def install
    bin.install Dir["wgc-*"].fetch(0) => "wgc"
    chmod 0755, bin/"wgc"
  end

  def caveats
    <<~EOS
      Documentation is available at:
        https://cosmo-docs.wundergraph.com/cli/intro
    EOS
  end

  test do
    ENV["PATH"] = bin.to_s
    assert_match "Usage: wgc", shell_output("#{bin}/wgc --help")
    assert_equal version.to_s, shell_output("#{bin}/wgc --version").strip
  end
end
