# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A template's header: a text, or a file of `mediaKind`
      class WhatsAppTemplateHeader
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

        # The kind of file a media header takes, null for a text header
        def media_kind
          @backing_store.get("mediaKind")
        end

        def media_kind=(value)
          @backing_store.set("mediaKind", value)
        end

        # The header's text, empty for a media header
        def text
          @backing_store.get("text")
        end

        def text=(value)
          @backing_store.set("text", value)
        end

        # The text's variable
        def variables
          @backing_store.get("variables")
        end

        def variables=(value)
          @backing_store.set("variables", value)
        end

        # Instantiates a new WhatsAppTemplateHeader and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whats_app_template_header
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsAppTemplateHeader.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "mediaKind" => ->(n) { @backing_store.set("mediaKind", n.get_enum_value(Sphericon::Generated::Models::WhatsAppMediaKind)) },
            "text" => ->(n) { @backing_store.set("text", n.get_string_value) },
            "variables" => ->(n) { @backing_store.set("variables", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::WhatsAppTemplateVariable.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("mediaKind", @backing_store.get("mediaKind"))
          writer.write_string_value("text", @backing_store.get("text"))
          writer.write_collection_of_object_values("variables", @backing_store.get("variables"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
