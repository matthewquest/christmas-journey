# Run from any directory with Ruby and unzip.
require 'digest'
require 'open3'
require 'yaml'

Dir.chdir(File.expand_path('..', __dir__))
dir = 'decks/christmas-journey'
manifest = YAML.safe_load(File.read("#{dir}/deck.yml"))
version = manifest.fetch('current')
entry = manifest.fetch('versions').find { |v| v['id'] == version }
abort "Missing manifest entry for #{version}" unless entry

path = File.join(dir, entry.fetch('file'))
abort "Size mismatch: #{path}" unless File.size(path) == entry.fetch('bytes')
abort "Checksum mismatch: #{path}" unless Digest::SHA256.file(path).hexdigest == entry.fetch('sha256')
parts, status = Open3.capture2('unzip', '-Z1', path)
abort "Invalid PowerPoint: #{path}" unless status.success? && parts.lines(chomp: true).include?('ppt/presentation.xml')
slides = parts.lines.grep(%r{^ppt/slides/slide\d+\.xml$}).size
abort "Unexpected slide count: #{slides}" unless slides == entry.fetch('slides')

files = IO.popen(%w[git ls-files -co --exclude-standard -z], &:read).split("\0")
files.each do |file|
  next unless File.file?(file)
  abort "File too large for this repository: #{file}" if File.size(file) >= 99 * 1024 * 1024
  next unless file.end_with?('.md')

  File.read(file).scan(/\]\(([^)]+)\)|(?:href|src)="([^"]+)"/).flatten.compact.each do |link|
    next if link.start_with?('https://', 'http://', '#')
    target = File.expand_path(link.split('#').first, File.dirname(file))
    abort "Broken link in #{file}: #{link}" unless File.exist?(target)
  end
end

download = "https://github.com/matthewquest/christmas-journey/raw/refs/heads/main/#{path}"
['README.md', "#{dir}/README.md"].each do |page|
  abort "Check download URL in #{page}" unless File.read(page).include?(download)
end
puts "#{version}: #{slides} slides, size, SHA-256 and documentation links verified."
