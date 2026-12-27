# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The data of `whatsapp.unsubscribed`
      class WhatsappUnsubscribedWebhookData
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

        # The broadcastId property
        def broadcast_id
          @backing_store.get("broadcastId")
        end

        def broadcast_id=(value)
          @backing_store.set("broadcastId", value)
        end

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

        # The number that opted out, in E.164
        def phone
          @backing_store.get("phone")
        end

        def phone=(value)
          @backing_store.set("phone", value)
        end

        # The Sending source left: everything, but for one chosen on the Preference page
        def scope
          @backing_store.get("scope")
        end

        def scope=(value)
          @backing_store.set("scope", value)
        end

        # How the person stopped
        def via
          @backing_store.get("via")
        end

        def via=(value)
          @backing_store.set("via", value)
        end

        # Instantiates a new WhatsappUnsubscribedWebhookData and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whatsapp_unsubscribed_webhook_data
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsappUnsubscribedWebhookData.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "automationId" => ->(n) { @backing_store.set("automationId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "broadcastId" => ->(n) { @backing_store.set("broadcastId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "contactId" => ->(n) { @backing_store.set("contactId", n.get_string_value) },
            "email" => ->(n) { @backing_store.set("email", n.get_object_value(->(pn) { Sphericon::Generated::Models::WhatsappUnsubscribedWebhookDataEmail.create_from_discriminator_value(pn) })) },
            "phone" => ->(n) { @backing_store.set("phone", n.get_string_value) },
            "scope" => ->(n) { @backing_store.set("scope", n.get_object_value(->(pn) { Sphericon::Generated::Models::OptOutWebhookScope.create_from_discriminator_value(pn) })) },
            "via" => ->(n) { @backing_store.set("via", n.get_enum_value(Sphericon::Generated::Models::OptOutVia)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("automationId", @backing_store.get("automationId"))
          writer.write_object_value("broadcastId", @backing_store.get("broadcastId"))
          writer.write_string_value("contactId", @backing_store.get("contactId"))
          writer.write_object_value("email", @backing_store.get("email"))
          writer.write_string_value("phone", @backing_store.get("phone"))
          writer.write_object_value("scope", @backing_store.get("scope"))
          writer.write_enum_value("via", @backing_store.get("via"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
