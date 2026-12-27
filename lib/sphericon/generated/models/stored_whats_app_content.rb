# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A WhatsApp message as a Broadcast keeps it: its template and the values it takes
      class StoredWhatsAppContent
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

        # The body's variables, in the template's order
        def body
          @backing_store.get("body")
        end

        def body=(value)
          @backing_store.set("body", value)
        end

        # The suffixes of the URL buttons that take one
        def buttons
          @backing_store.get("buttons")
        end

        def buttons=(value)
          @backing_store.set("buttons", value)
        end

        # The file of a media header, omitted when the template has none
        def header_media
          @backing_store.get("headerMedia")
        end

        def header_media=(value)
          @backing_store.set("headerMedia", value)
        end

        # The text header's variable, omitted when the header has none
        def header_text
          @backing_store.get("headerText")
        end

        def header_text=(value)
          @backing_store.set("headerText", value)
        end

        # The template's language code, such as `en_US`
        def template_language
          @backing_store.get("templateLanguage")
        end

        def template_language=(value)
          @backing_store.set("templateLanguage", value)
        end

        # The template's name
        def template_name
          @backing_store.get("templateName")
        end

        def template_name=(value)
          @backing_store.set("templateName", value)
        end

        # Instantiates a new StoredWhatsAppContent and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a stored_whats_app_content
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          StoredWhatsAppContent.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "body" => ->(n) { @backing_store.set("body", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::StoredWhatsAppVariable.create_from_discriminator_value(pn) })) },
            "buttons" => ->(n) { @backing_store.set("buttons", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::StoredWhatsAppButtonValue.create_from_discriminator_value(pn) })) },
            "headerMedia" => ->(n) { @backing_store.set("headerMedia", n.get_object_value(->(pn) { Sphericon::Generated::Models::StoredWhatsAppHeaderMedia.create_from_discriminator_value(pn) })) },
            "headerText" => ->(n) { @backing_store.set("headerText", n.get_object_value(->(pn) { Sphericon::Generated::Models::StoredWhatsAppVariable.create_from_discriminator_value(pn) })) },
            "templateLanguage" => ->(n) { @backing_store.set("templateLanguage", n.get_string_value) },
            "templateName" => ->(n) { @backing_store.set("templateName", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("body", @backing_store.get("body"))
          writer.write_collection_of_object_values("buttons", @backing_store.get("buttons"))
          writer.write_object_value("headerMedia", @backing_store.get("headerMedia"))
          writer.write_object_value("headerText", @backing_store.get("headerText"))
          writer.write_string_value("templateLanguage", @backing_store.get("templateLanguage"))
          writer.write_string_value("templateName", @backing_store.get("templateName"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
