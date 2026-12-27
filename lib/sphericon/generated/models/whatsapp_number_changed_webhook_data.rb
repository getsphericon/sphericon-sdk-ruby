# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The data of `whatsapp.number_changed` (ADR 0155)
      class WhatsappNumberChangedWebhookData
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

        # The email property
        def email
          @backing_store.get("email")
        end

        def email=(value)
          @backing_store.set("email", value)
        end

        # The number the person has now, in E.164; null when WhatsApp did not tell it
        def new_phone
          @backing_store.get("newPhone")
        end

        def new_phone=(value)
          @backing_store.set("newPhone", value)
        end

        # The observedAt property
        def observed_at
          @backing_store.get("observedAt")
        end

        def observed_at=(value)
          @backing_store.set("observedAt", value)
        end

        # The number the person had before, in E.164: the Contact's, which keeps its consent
        def old_phone
          @backing_store.get("oldPhone")
        end

        def old_phone=(value)
          @backing_store.set("oldPhone", value)
        end

        # Instantiates a new WhatsappNumberChangedWebhookData and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whatsapp_number_changed_webhook_data
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsappNumberChangedWebhookData.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "contactId" => ->(n) { @backing_store.set("contactId", n.get_string_value) },
            "email" => ->(n) { @backing_store.set("email", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsappNumberChangedWebhookDataEmail.create_from_discriminator_value(pn) })) },
            "newPhone" => ->(n) { @backing_store.set("newPhone", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsappNumberChangedWebhookDataNewPhone.create_from_discriminator_value(pn) })) },
            "observedAt" => ->(n) { @backing_store.set("observedAt", n.get_date_time_value) },
            "oldPhone" => ->(n) { @backing_store.set("oldPhone", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("contactId", @backing_store.get("contactId"))
          writer.write_object_value("email", @backing_store.get("email"))
          writer.write_object_value("newPhone", @backing_store.get("newPhone"))
          writer.write_date_time_value("observedAt", @backing_store.get("observedAt"))
          writer.write_string_value("oldPhone", @backing_store.get("oldPhone"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
