# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What brought a contact to the site, or the lead it left in an ad platform's form. The campaign and the UTM parameters are as the address or the platform gave them, null when not given
      class ContactSource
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

        # The automation, for the kind `message`
        def automation_id
          @backing_store.get("automationId")
        end

        def automation_id=(value)
          @backing_store.set("automationId", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The broadcast, for the kind `message`
        def broadcast_id
          @backing_store.get("broadcastId")
        end

        def broadcast_id=(value)
          @backing_store.set("broadcastId", value)
        end

        # The campaign's id: `utm_id` or the lead's
        def campaign_id
          @backing_store.get("campaignId")
        end

        def campaign_id=(value)
          @backing_store.set("campaignId", value)
        end

        # The campaign's name: `utm_campaign` or the lead's
        def campaign_name
          @backing_store.get("campaignName")
        end

        def campaign_name=(value)
          @backing_store.set("campaignName", value)
        end

        # What it is
        def kind
          @backing_store.get("kind")
        end

        def kind=(value)
          @backing_store.set("kind", value)
        end

        # When the visit started or the lead was left
        def occurred_at
          @backing_store.get("occurredAt")
        end

        def occurred_at=(value)
          @backing_store.set("occurredAt", value)
        end

        # The page before the visit, without its query
        def referrer
          @backing_store.get("referrer")
        end

        def referrer=(value)
          @backing_store.set("referrer", value)
        end

        # `utm_content`
        def utm_content
          @backing_store.get("utmContent")
        end

        def utm_content=(value)
          @backing_store.set("utmContent", value)
        end

        # `utm_medium`
        def utm_medium
          @backing_store.get("utmMedium")
        end

        def utm_medium=(value)
          @backing_store.set("utmMedium", value)
        end

        # `utm_source`
        def utm_source
          @backing_store.get("utmSource")
        end

        def utm_source=(value)
          @backing_store.set("utmSource", value)
        end

        # `utm_term`
        def utm_term
          @backing_store.get("utmTerm")
        end

        def utm_term=(value)
          @backing_store.set("utmTerm", value)
        end

        # Instantiates a new ContactSource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a contact_source
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          ContactSource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "automationId" => ->(n) { @backing_store.set("automationId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "broadcastId" => ->(n) { @backing_store.set("broadcastId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "campaignId" => ->(n) { @backing_store.set("campaignId", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceCampaignId.create_from_discriminator_value(pn) })) },
            "campaignName" => ->(n) { @backing_store.set("campaignName", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceCampaignName.create_from_discriminator_value(pn) })) },
            "kind" => ->(n) { @backing_store.set("kind", n.get_enum_value(Sphericon::Generated::Models::ContactSourceKind)) },
            "occurredAt" => ->(n) { @backing_store.set("occurredAt", n.get_date_time_value) },
            "referrer" => ->(n) { @backing_store.set("referrer", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceReferrer.create_from_discriminator_value(pn) })) },
            "utmContent" => ->(n) { @backing_store.set("utmContent", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceUtmContent.create_from_discriminator_value(pn) })) },
            "utmMedium" => ->(n) { @backing_store.set("utmMedium", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceUtmMedium.create_from_discriminator_value(pn) })) },
            "utmSource" => ->(n) { @backing_store.set("utmSource", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceUtmSource.create_from_discriminator_value(pn) })) },
            "utmTerm" => ->(n) { @backing_store.set("utmTerm", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactSourceUtmTerm.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("automationId", @backing_store.get("automationId"))
          writer.write_object_value("broadcastId", @backing_store.get("broadcastId"))
          writer.write_object_value("campaignId", @backing_store.get("campaignId"))
          writer.write_object_value("campaignName", @backing_store.get("campaignName"))
          writer.write_enum_value("kind", @backing_store.get("kind"))
          writer.write_date_time_value("occurredAt", @backing_store.get("occurredAt"))
          writer.write_object_value("referrer", @backing_store.get("referrer"))
          writer.write_object_value("utmContent", @backing_store.get("utmContent"))
          writer.write_object_value("utmMedium", @backing_store.get("utmMedium"))
          writer.write_object_value("utmSource", @backing_store.get("utmSource"))
          writer.write_object_value("utmTerm", @backing_store.get("utmTerm"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
