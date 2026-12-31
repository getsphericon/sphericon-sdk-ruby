# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The Variant of a WhatsApp Broadcast as an update writes it
      class UpdateWhatsAppBroadcastVariantInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The Channel the content is for: the Broadcast's own
        def channel
          @backing_store.get("channel")
        end

        def channel=(value)
          @backing_store.set("channel", value)
        end

        # The template and the values it takes, written whole
        def content
          @backing_store.get("content")
        end

        def content=(value)
          @backing_store.set("content", value)
        end

        # The id of the Variant to write; omitted is the Variant at its place in the list when no Variant names an id, else a new one
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # Instantiates a new UpdateWhatsAppBroadcastVariantInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a update_whats_app_broadcast_variant_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UpdateWhatsAppBroadcastVariantInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "channel" => ->(n) { @backing_store.set("channel", n.get_enum_value(Sphericon::Generated::Models::UpdateWhatsAppBroadcastVariantInputChannel)) },
            "content" => ->(n) { @backing_store.set("content", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsAppContent.create_from_discriminator_value(pn) })) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("channel", @backing_store.get("channel"))
          writer.write_object_value("content", @backing_store.get("content"))
          writer.write_string_value("id", @backing_store.get("id"))
        end
      end
    end
  end
end
