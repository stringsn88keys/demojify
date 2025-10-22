# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "demojify"
  spec.version       = "0.1.0"
  spec.authors       = ["stringsn88keys"]
  spec.email         = [""]
  
  spec.summary       = "Convert emoji to ASCII-friendly text representations"
  spec.description   = "A gem to convert all emoji in scripts to their [alt text] equivalents in ASCII-friendly characters"
  spec.homepage      = "https://github.com/stringsn88keys/demojify"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.6.0"
  
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  
  spec.files = Dir.glob("{lib,bin}/**/*") + %w[LICENSE README.md]
  spec.bindir        = "bin"
  spec.executables   = ["demojify"]
  spec.require_paths = ["lib"]
  
  spec.add_dependency "gemoji", "~> 4.0"
  
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rake", "~> 13.0"
end
