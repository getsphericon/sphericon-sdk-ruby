# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A variable of a template's text or button URL
      class WhatsAppTemplateVariable
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel
        include MicrosoftKiotaAbstractions::AdditionalDataHolder

        # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
        def additional_data
          @backing_store.get("AdditionalData")
        end

        def additional_data=(value)
          @backing_store.set("AdditionalData", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The name its value is sent under, empty for a numbered one
        def parameter_name
          @backing_store.get("parameterName")
        end

        def parameter_name=(value)
          @backing_store.set("parameterName", value)
        end

        # What stands between the braces
        def placeholder
          @backing_store.get("placeholder")
        end

        def placeholder=(value)
          @backing_store.set("placeholder", value)
        end

        # Instantiates a new WhatsAppTemplateVariable and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whats_app_template_variable
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsAppTemplateVariable.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "parameterName" => ->(n) { @backing_store.set("parameterName", n.get_string_value) },
            "placeholder" => ->(n) { @backing_store.set("placeholder", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("parameterName", @backing_store.get("parameterName"))
          writer.write_string_value("placeholder", @backing_store.get("placeholder"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
