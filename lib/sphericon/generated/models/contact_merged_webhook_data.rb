# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      class ContactMergedWebhookData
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

        # An id: a decimal string
        def contact_id
          @backing_store.get("contactId")
        end

        def contact_id=(value)
          @backing_store.set("contactId", value)
        end

        # The droppedKeys property
        def dropped_keys
          @backing_store.get("droppedKeys")
        end

        def dropped_keys=(value)
          @backing_store.set("droppedKeys", value)
        end

        # An id: a decimal string
        def merged_contact_id
          @backing_store.get("mergedContactId")
        end

        def merged_contact_id=(value)
          @backing_store.set("mergedContactId", value)
        end

        # An id: a decimal string
        def user_id
          @backing_store.get("userId")
        end

        def user_id=(value)
          @backing_store.set("userId", value)
        end

        # Instantiates a new ContactMergedWebhookData and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a contact_merged_webhook_data
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          ContactMergedWebhookData.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "contactId" => ->(n) { @backing_store.set("contactId", n.get_string_value) },
            "droppedKeys" => ->(n) { @backing_store.set("droppedKeys", n.get_collection_of_primitive_values(String)) },
            "mergedContactId" => ->(n) { @backing_store.set("mergedContactId", n.get_string_value) },
            "userId" => ->(n) { @backing_store.set("userId", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("contactId", @backing_store.get("contactId"))
          writer.write_collection_of_primitive_values("droppedKeys", @backing_store.get("droppedKeys"))
          writer.write_string_value("mergedContactId", @backing_store.get("mergedContactId"))
          writer.write_string_value("userId", @backing_store.get("userId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
