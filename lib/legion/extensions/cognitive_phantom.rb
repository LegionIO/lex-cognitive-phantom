# frozen_string_literal: true

require 'securerandom'
require 'legion/extensions/cognitive_phantom/version'
require 'legion/extensions/cognitive_phantom/helpers/constants'
require 'legion/extensions/cognitive_phantom/helpers/phantom_signal'
require 'legion/extensions/cognitive_phantom/helpers/phantom_limb'
require 'legion/extensions/cognitive_phantom/helpers/phantom_engine'
require 'legion/extensions/cognitive_phantom/runners/cognitive_phantom'

module Legion
  module Extensions
    module CognitivePhantom
      extend Legion::Extensions::Core if Legion::Extensions.const_defined? :Core
    end
  end
end
