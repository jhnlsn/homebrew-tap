# frozen_string_literal: true

require "digest"
require "open3"

def download(url)
  data, status = Open3.capture2("curl", "-fsSL", "--proto", "=https", "--retry", "3", url, binmode: true)
  abort "Download failed for #{url}" unless status.success?
  data
end

path = "Formula/shenan.rb"
formula = File.read(path)
base = "https://github.com/jhnlsn/shenan/releases/download"
current = formula[%r{#{Regexp.escape(base)}/(v\d+\.\d+\.\d+)/}, 1] or abort "Missing Shenan version"
check = ARGV == ["--check"]
tag = check ? current : ARGV.fetch(0)
abort "Expected vMAJOR.MINOR.PATCH" unless tag.match?(/\Av\d+\.\d+\.\d+\z/)
abort "Refusing a downgrade" if Gem::Version.new(tag[1..]) < Gem::Version.new(current[1..])

targets = %w[x86_64-apple-darwin aarch64-apple-darwin x86_64-unknown-linux-gnu aarch64-unknown-linux-gnu]
targets.each do |target|
  archive = "shenan-#{tag}-#{target}.tar.gz"
  url = "#{base}/#{tag}/#{archive}"
  digest = Digest::SHA256.hexdigest(download(url))
  abort "Invalid checksum for #{archive}" unless download("#{url}.sha256").split == [digest, archive]

  old_url = "#{base}/#{current}/shenan-#{current}-#{target}.tar.gz"
  pin = /url "#{Regexp.escape(old_url)}"\n      sha256 "[0-9a-f]{64}"/
  abort "Expected one pin for #{target}" unless formula.scan(pin).one?
  formula.sub!(pin, %(url "#{url}"\n      sha256 "#{digest}"))
end

if tag == current
  abort "Release no longer matches pinned checksums" unless formula == File.read(path)
else
  File.write(path, formula)
end
