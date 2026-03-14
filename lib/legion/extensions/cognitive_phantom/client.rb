# frozen_string_literal: true

require 'legion/extensions/cognitive_phantom/helpers/constants'
require 'legion/extensions/cognitive_phantom/helpers/phantom_signal'
require 'legion/extensions/cognitive_phantom/helpers/phantom_limb'
require 'legion/extensions/cognitive_phantom/helpers/phantom_engine'
require 'legion/extensions/cognitive_phantom/runners/cognitive_phantom'

module Legion
  module Extensions
    module CognitivePhantom
      class Client
        include Runners::CognitivePhantom

        def initialize(**)
          @phantom_engine = Helpers::PhantomEngine.new
        end

        private

        attr_reader :phantom_engine
      end
    end
  end
end
