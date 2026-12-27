# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The value of one variable of a template
      class WhatsAppVariable
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The name the value is sent under, as the template list gives it: empty for a numbered variable, whose value goes by its place
        def parameter_name
          @backing_store.get("parameterName")
        end

        def parameter_name=(value)
          @backing_store.set("parameterName", value)
        end

        # What stands between the braces in the template's text, such as `1` or `first_name`
        def placeholder
          @backing_store.get("placeholder")
        end

        def placeholder=(value)
          @backing_store.set("placeholder", value)
        end

        # A Liquid expression the value is rendered from
        def value
          @backing_store.get("value")
        end

        def value=(value)
          @backing_store.set("value", value)
        end

        # Instantiates a new WhatsAppVariable and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whats_app_variable
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsAppVariable.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "parameterName" => ->(n) { @backing_store.set("parameterName", n.get_string_value) },
            "placeholder" => ->(n) { @backing_store.set("placeholder", n.get_string_value) },
            "value" => ->(n) { @backing_store.set("value", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("parameterName", @backing_store.get("parameterName"))
          writer.write_string_value("placeholder", @backing_store.get("placeholder"))
          writer.write_string_value("value", @backing_store.get("value"))
        end
      end
    end
  end
end
