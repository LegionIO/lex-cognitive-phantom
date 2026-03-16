# frozen_string_literal: true

require_relative 'lib/legion/extensions/cognitive_phantom/version'

Gem::Specification.new do |spec|
  spec.name          = 'lex-cognitive-phantom'
  spec.version       = Legion::Extensions::CognitivePhantom::VERSION
  spec.authors       = ['Esity']
  spec.email         = ['matthewdiverson@gmail.com']

  spec.summary       = 'LEX Cognitive Phantom'
  spec.description   = 'Phantom limb model for AI: ghost signals from removed capabilities fade over time as the agent adapts'
  spec.homepage      = 'https://github.com/LegionIO/lex-cognitive-phantom'
  spec.license       = 'MIT'
  spec.required_ruby_version = '>= 3.4'

  spec.metadata['homepage_uri']      = 'https://github.com/LegionIO/lex-cognitive-phantom'
  spec.metadata['source_code_uri']   = 'https://github.com/LegionIO/lex-cognitive-phantom'
  spec.metadata['documentation_uri'] = 'https://github.com/LegionIO/lex-cognitive-phantom'
  spec.metadata['changelog_uri']     = 'https://github.com/LegionIO/lex-cognitive-phantom'
  spec.metadata['bug_tracker_uri']   = 'https://github.com/LegionIO/lex-cognitive-phantom/issues'
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files         = `git ls-files -z`.split("\x0").reject { |f| f.match(%r{\A(?:test|spec|features)/}) }
  spec.require_paths = ['lib']
  spec.add_development_dependency 'legion-gaia'
end
