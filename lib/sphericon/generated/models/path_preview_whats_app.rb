# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The WhatsApp template message a send Step would send: the values rendered for the Contact. Meta keeps the template's text, which the Integration's template list reads.
      class PathPreviewWhatsApp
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

        # The values of the body's variables, in the content's order
        def body
          @backing_store.get("body")
        end

        def body=(value)
          @backing_store.set("body", value)
        end

        # The suffixes of the URL buttons that take one, in the content's order. A full link of a button whose `tracksSuffix` is set is the page the button opens: a send puts a short link in its place
        def buttons
          @backing_store.get("buttons")
        end

        def buttons=(value)
          @backing_store.set("buttons", value)
        end

        # The media header's URL, empty when there is none
        def header_media_url
          @backing_store.get("headerMediaUrl")
        end

        def header_media_url=(value)
          @backing_store.set("headerMediaUrl", value)
        end

        # The value of the text header's variable, empty when there is none
        def header_text
          @backing_store.get("headerText")
        end

        def header_text=(value)
          @backing_store.set("headerText", value)
        end

        # The Integration the message would go through, omitted when the Workspace is held or has none for WhatsApp
        def integration_id
          @backing_store.get("integrationId")
        end

        def integration_id=(value)
          @backing_store.set("integrationId", value)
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

        # Instantiates a new PathPreviewWhatsApp and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a path_preview_whats_app
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          PathPreviewWhatsApp.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "body" => ->(n) { @backing_store.set("body", n.get_collection_of_primitive_values(String)) },
            "buttons" => ->(n) { @backing_store.set("buttons", n.get_collection_of_primitive_values(String)) },
            "headerMediaUrl" => ->(n) { @backing_store.set("headerMediaUrl", n.get_string_value) },
            "headerText" => ->(n) { @backing_store.set("headerText", n.get_string_value) },
            "integrationId" => ->(n) { @backing_store.set("integrationId", n.get_string_value) },
            "templateLanguage" => ->(n) { @backing_store.set("templateLanguage", n.get_string_value) },
            "templateName" => ->(n) { @backing_store.set("templateName", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_primitive_values("body", @backing_store.get("body"))
          writer.write_collection_of_primitive_values("buttons", @backing_store.get("buttons"))
          writer.write_string_value("headerMediaUrl", @backing_store.get("headerMediaUrl"))
          writer.write_string_value("headerText", @backing_store.get("headerText"))
          writer.write_string_value("integrationId", @backing_store.get("integrationId"))
          writer.write_string_value("templateLanguage", @backing_store.get("templateLanguage"))
          writer.write_string_value("templateName", @backing_store.get("templateName"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
