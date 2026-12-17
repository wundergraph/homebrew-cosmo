# frozen_string_literal: true

require "json"

version = ARGV.fetch(0)
release = JSON.parse($stdin.read)
unless version.match?(/\A\d+\.\d+\.\d+\z/) && release.fetch("tag_name") == "wgc@#{version}" &&
       !release["draft"] && !release["prerelease"]
  abort "Expected a stable wgc@#{version} release"
end

assets = release.fetch("assets").to_h { |asset| [asset.fetch("name"), asset] }
formula = File.read(File.expand_path("../../Formula/wgc.rb", __dir__))
abort "Missing formula version" unless formula.sub!(/^  version ".*"$/, %(  version "#{version}"))
formula.sub!(/^  bottle do\n.*?^  end\n\n/m, "")

# Match by filename, not by the order GitHub returns assets or the position of a checksum.
updated = []
formula.gsub!(%r{(url ".*/(wgc-[\w-]+\.gz)"\n +sha256 ")[a-f0-9]{64}"}) do
  prefix, name = Regexp.last_match.captures
  asset = assets.fetch(name) { abort "Missing #{name} on wgc@#{version}" }
  digest = asset["digest"]
  unless asset["state"] == "uploaded" && digest&.match?(/\Asha256:[a-f0-9]{64}\z/)
    abort "Expected an uploaded #{name} with a SHA-256 digest on wgc@#{version}"
  end

  updated << name
  %(#{prefix}#{digest.delete_prefix("sha256:")}")
end
abort "Expected four distinct wgc binaries" unless updated.uniq.size == 4
print formula
