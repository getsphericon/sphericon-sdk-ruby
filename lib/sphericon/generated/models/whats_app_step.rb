# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A Step that sends a WhatsApp message through the Integration it names
      class WhatsAppStep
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

        # The template and its values; null while none is chosen. Besides the Contact's fields a value binds `event.action`, `event.properties` and `unsubscribe_url`
        def content
          @backing_store.get("content")
        end

        def content=(value)
          @backing_store.set("content", value)
        end

        # The Step's id
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # The Integration the Step sends through, of the WhatsApp Channel; null is the Channel's default
        def integration_id
          @backing_store.get("integrationId")
        end

        def integration_id=(value)
          @backing_store.set("integrationId", value)
        end

        # The type property
        def type
          @backing_store.get("type")
        end

        def type=(value)
          @backing_store.set("type", value)
        end

        # Instantiates a new WhatsAppStep and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whats_app_step
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsAppStep.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "content" => ->(n) { @backing_store.set("content", n.get_object_value(->(pn) { Sphericon::Generated::Models::StoredWhatsAppContent.create_from_discriminator_value(pn) })) },
            "id" => ->(n) { @backing_store.set("id", n.get_guid_value) },
            "integrationId" => ->(n) { @backing_store.set("integrationId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "type" => ->(n) { @backing_store.set("type", n.get_enum_value(Sphericon::Generated::Models::WhatsAppStepType)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("content", @backing_store.get("content"))
          writer.write_guid_value("id", @backing_store.get("id"))
          writer.write_object_value("integrationId", @backing_store.get("integrationId"))
          writer.write_enum_value("type", @backing_store.get("type"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
