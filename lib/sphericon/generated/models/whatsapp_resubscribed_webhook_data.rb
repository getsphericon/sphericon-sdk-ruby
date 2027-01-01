# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The data of `whatsapp.resubscribed`
      class WhatsappResubscribedWebhookData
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

        # The automationId property
        def automation_id
          @backing_store.get("automationId")
        end

        def automation_id=(value)
          @backing_store.set("automationId", value)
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

        # The observedAt property
        def observed_at
          @backing_store.get("observedAt")
        end

        def observed_at=(value)
          @backing_store.set("observedAt", value)
        end

        # The number that returned, in E.164
        def phone
          @backing_store.get("phone")
        end

        def phone=(value)
          @backing_store.set("phone", value)
        end

        # The Sending source the person returned to
        def source
          @backing_store.get("source")
        end

        def source=(value)
          @backing_store.set("source", value)
        end

        # The topicId property
        def topic_id
          @backing_store.get("topicId")
        end

        def topic_id=(value)
          @backing_store.set("topicId", value)
        end

        # How the person returned
        def via
          @backing_store.get("via")
        end

        def via=(value)
          @backing_store.set("via", value)
        end

        # Instantiates a new WhatsappResubscribedWebhookData and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whatsapp_resubscribed_webhook_data
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsappResubscribedWebhookData.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "automationId" => ->(n) { @backing_store.set("automationId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "contactId" => ->(n) { @backing_store.set("contactId", n.get_string_value) },
            "email" => ->(n) { @backing_store.set("email", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsappResubscribedWebhookDataEmail.create_from_discriminator_value(pn) })) },
            "observedAt" => ->(n) { @backing_store.set("observedAt", n.get_date_time_value) },
            "phone" => ->(n) { @backing_store.set("phone", n.get_string_value) },
            "source" => ->(n) { @backing_store.set("source", n.get_enum_value(Sphericon::Generated::Models::SendingSourceKind)) },
            "topicId" => ->(n) { @backing_store.set("topicId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "via" => ->(n) { @backing_store.set("via", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("automationId", @backing_store.get("automationId"))
          writer.write_string_value("contactId", @backing_store.get("contactId"))
          writer.write_object_value("email", @backing_store.get("email"))
          writer.write_date_time_value("observedAt", @backing_store.get("observedAt"))
          writer.write_string_value("phone", @backing_store.get("phone"))
          writer.write_enum_value("source", @backing_store.get("source"))
          writer.write_object_value("topicId", @backing_store.get("topicId"))
          writer.write_string_value("via", @backing_store.get("via"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
