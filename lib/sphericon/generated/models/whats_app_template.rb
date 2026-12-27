# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # An approved marketing template of a number's Messaging account
      class WhatsAppTemplate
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

        # The body
        def body
          @backing_store.get("body")
        end

        def body=(value)
          @backing_store.set("body", value)
        end

        # The buttons, in their order
        def buttons
          @backing_store.get("buttons")
        end

        def buttons=(value)
          @backing_store.set("buttons", value)
        end

        # The footer's text, empty when it has none
        def footer
          @backing_store.get("footer")
        end

        def footer=(value)
          @backing_store.set("footer", value)
        end

        # The header, null when it has none
        def header
          @backing_store.get("header")
        end

        def header=(value)
          @backing_store.set("header", value)
        end

        # Its language code
        def language
          @backing_store.get("language")
        end

        def language=(value)
          @backing_store.set("language", value)
        end

        # The template's name
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # Instantiates a new WhatsAppTemplate and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whats_app_template
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsAppTemplate.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "body" => ->(n) { @backing_store.set("body", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsAppTemplateBody.create_from_discriminator_value(pn) })) },
            "buttons" => ->(n) { @backing_store.set("buttons", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::WhatsAppTemplateButton.create_from_discriminator_value(pn) })) },
            "footer" => ->(n) { @backing_store.set("footer", n.get_string_value) },
            "header" => ->(n) { @backing_store.set("header", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsAppTemplateHeader.create_from_discriminator_value(pn) })) },
            "language" => ->(n) { @backing_store.set("language", n.get_string_value) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("body", @backing_store.get("body"))
          writer.write_collection_of_object_values("buttons", @backing_store.get("buttons"))
          writer.write_string_value("footer", @backing_store.get("footer"))
          writer.write_object_value("header", @backing_store.get("header"))
          writer.write_string_value("language", @backing_store.get("language"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
