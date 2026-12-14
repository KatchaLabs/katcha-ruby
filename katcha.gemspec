# frozen_string_literal: true

require_relative "lib/katcha/version"

Gem::Specification.new do |spec|
  spec.name          = "katcha"
  spec.version       = Katcha::VERSION
  spec.authors       = ["Katcha"]

  spec.summary       = "Katcha library in Ruby"
  spec.description   = "Display and verify katcha service captcha"
  spec.homepage      = "https://docs.katcha.eu/plugins"
  spec.add_dependency "faraday", ">= 1.0", "< 3"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/KatchaLabs/katcha-ruby"
  spec.metadata["changelog_uri"] = "https://docs.katcha.eu/plugins"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{\A(?:test|spec|features)/}) }
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
end
