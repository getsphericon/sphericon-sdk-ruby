# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A WhatsApp user id keyed to the contact's number (ADR 0155)
      class ContactExportWhatsappUserId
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

        # Creation timestamp
        def created_at
          @backing_store.get("createdAt")
        end

        def created_at=(value)
          @backing_store.set("createdAt", value)
        end

        # The number the id stands for, or its hash once its contact was erased
        def destination
          @backing_store.get("destination")
        end

        def destination=(value)
          @backing_store.set("destination", value)
        end

        # Unique identifier
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # The person's id in one WhatsApp business portfolio
        def whatsapp_user_id
          @backing_store.get("whatsappUserId")
        end

        def whatsapp_user_id=(value)
          @backing_store.set("whatsappUserId", value)
        end

        # Instantiates a new ContactExportWhatsappUserId and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a contact_export_whatsapp_user_id
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          ContactExportWhatsappUserId.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "createdAt" => ->(n) { @backing_store.set("createdAt", n.get_date_time_value) },
            "destination" => ->(n) { @backing_store.set("destination", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactExportWhatsappUserIdDestination.create_from_discriminator_value(pn) })) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "whatsappUserId" => ->(n) { @backing_store.set("whatsappUserId", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_date_time_value("createdAt", @backing_store.get("createdAt"))
          writer.write_object_value("destination", @backing_store.get("destination"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_string_value("whatsappUserId", @backing_store.get("whatsappUserId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
