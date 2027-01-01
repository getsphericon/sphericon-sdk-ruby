# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What one advertising campaign spent on one day, as one origin gave it
      class AdSpendResource
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel
        include MicrosoftKiotaAbstractions::AdditionalDataHolder

        # The ad account; null when the origin named none
        def account_id
          @backing_store.get("accountId")
        end

        def account_id=(value)
          @backing_store.set("accountId", value)
        end

        # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
        def additional_data
          @backing_store.get("AdditionalData")
        end

        def additional_data=(value)
          @backing_store.set("AdditionalData", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The campaign's id at its platform; null when the origin gave only the name
        def campaign_id
          @backing_store.get("campaignId")
        end

        def campaign_id=(value)
          @backing_store.set("campaignId", value)
        end

        # The campaign's name; null when the origin gave only the id
        def campaign_name
          @backing_store.get("campaignName")
        end

        def campaign_name=(value)
          @backing_store.set("campaignName", value)
        end

        # How often the ads were clicked; null when unknown
        def clicks
          @backing_store.get("clicks")
        end

        def clicks=(value)
          @backing_store.set("clicks", value)
        end

        # Creation timestamp
        def created_at
          @backing_store.get("createdAt")
        end

        def created_at=(value)
          @backing_store.set("createdAt", value)
        end

        # The currency of `spend`
        def currency
          @backing_store.get("currency")
        end

        def currency=(value)
          @backing_store.set("currency", value)
        end

        # The day, in the ad account's own time zone
        def day
          @backing_store.get("day")
        end

        def day=(value)
          @backing_store.set("day", value)
        end

        # Unique identifier: it stays when the row is sent again
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # How often the ads were shown; null when unknown
        def impressions
          @backing_store.get("impressions")
        end

        def impressions=(value)
          @backing_store.set("impressions", value)
        end

        # Where the row came from. Rows of two origins stand side by side, unless a Connection replaces the others
        def origin
          @backing_store.get("origin")
        end

        def origin=(value)
          @backing_store.set("origin", value)
        end

        # What the campaign spent that day
        def spend
          @backing_store.get("spend")
        end

        def spend=(value)
          @backing_store.set("spend", value)
        end

        # Last update timestamp
        def updated_at
          @backing_store.get("updatedAt")
        end

        def updated_at=(value)
          @backing_store.set("updatedAt", value)
        end

        # Instantiates a new AdSpendResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "accountId" => ->(n) { @backing_store.set("accountId", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendResourceAccountId.create_from_discriminator_value(pn) })) },
            "campaignId" => ->(n) { @backing_store.set("campaignId", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendResourceCampaignId.create_from_discriminator_value(pn) })) },
            "campaignName" => ->(n) { @backing_store.set("campaignName", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendResourceCampaignName.create_from_discriminator_value(pn) })) },
            "clicks" => ->(n) { @backing_store.set("clicks", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendResourceClicks.create_from_discriminator_value(pn) })) },
            "createdAt" => ->(n) { @backing_store.set("createdAt", n.get_date_time_value) },
            "currency" => ->(n) { @backing_store.set("currency", n.get_string_value) },
            "day" => ->(n) { @backing_store.set("day", n.get_date_value) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "impressions" => ->(n) { @backing_store.set("impressions", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendResourceImpressions.create_from_discriminator_value(pn) })) },
            "origin" => ->(n) { @backing_store.set("origin", n.get_enum_value(Sphericon::Generated::Models::AdSpendOrigin)) },
            "spend" => ->(n) { @backing_store.set("spend", n.get_string_value) },
            "updatedAt" => ->(n) { @backing_store.set("updatedAt", n.get_date_time_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("accountId", @backing_store.get("accountId"))
          writer.write_object_value("campaignId", @backing_store.get("campaignId"))
          writer.write_object_value("campaignName", @backing_store.get("campaignName"))
          writer.write_object_value("clicks", @backing_store.get("clicks"))
          writer.write_date_time_value("createdAt", @backing_store.get("createdAt"))
          writer.write_string_value("currency", @backing_store.get("currency"))
          writer.write_date_value("day", @backing_store.get("day"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_object_value("impressions", @backing_store.get("impressions"))
          writer.write_enum_value("origin", @backing_store.get("origin"))
          writer.write_string_value("spend", @backing_store.get("spend"))
          writer.write_date_time_value("updatedAt", @backing_store.get("updatedAt"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
