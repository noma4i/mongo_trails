# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('lib', __dir__)
require 'mongo_trails/version'

Gem::Specification.new do |s|
  s.name = 'mongo_trails'
  s.version = MongoTrails::VERSION
  s.platform = Gem::Platform::RUBY
  s.summary = 'PaperTrail addon to store versions in MongoDB'
  s.description = <<~DSC
    PaperTrail addon to store versions in MongoDB
  DSC
  s.homepage = 'https://github.com/noma4i/mongo_trails'
  s.metadata['homepage_uri'] = s.homepage
  s.metadata['source_code_uri'] = s.homepage
  s.metadata['allowed_push_host'] = 'https://rubygems.org'
  s.metadata['rubygems_mfa_required'] = 'true'
  s.authors = ['Alex Tsirel', 'Ivan Romanyuk']
  s.email = ['noma4i@gmail.com']
  s.license = 'MIT'

  s.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|features)/}) }
  end

  s.bindir        = 'exe'
  s.executables   = s.files.grep(%r{^exe/}) { |f| File.basename(f) }
  s.require_paths = ['lib']

  # CVE-2026-135226: Extended JSON type confusion fixed in bson 5.2.1
  s.add_dependency 'bson', '>= 5.2.1', '< 6'
  s.add_dependency 'mongoid', '>= 7', '< 10'
  s.add_dependency 'ostruct'
  s.add_dependency 'paper_trail', '>= 16', '< 18'
  s.add_dependency 'sidekiq', '>= 6.5', '< 9'

  s.required_ruby_version = '>= 3.2'
end
