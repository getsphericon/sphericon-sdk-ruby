# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What one campaign spent on one day. The account, the campaign and the day name the row: sent again,it replaces the one before whole
      class AdSpendInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # The ad account, when you know it. It is a part of the row's name: send it always or never
        def account_id
          @backing_store.get("accountId")
        end

        def account_id=(value)
          @backing_store.set("accountId", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The campaign's id at its platform, which names the campaign. Send it whenever you know it: acampaign can be renamed
        def campaign_id
          @backing_store.get("campaignId")
        end

        def campaign_id=(value)
          @backing_store.set("campaignId", value)
        end

        # The campaign's name. Without `campaignId` it names the campaign, letter for letter: a row with an idand the same name is the same campaign, and the one sent last replaces the other. A name thatseveral ids have that day is refused
        def campaign_name
          @backing_store.get("campaignName")
        end

        def campaign_name=(value)
          @backing_store.set("campaignName", value)
        end

        # How often the ads were clicked; unknown when omitted
        def clicks
          @backing_store.get("clicks")
        end

        def clicks=(value)
          @backing_store.set("clicks", value)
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

        # How often the ads were shown; unknown when omitted
        def impressions
          @backing_store.get("impressions")
        end

        def impressions=(value)
          @backing_store.set("impressions", value)
        end

        # What the campaign spent that day, a decimal in the main unit of the currency with no more placesthan the currency has: `12.50` for USD, `1250` for JPY. Never negative
        def spend
          @backing_store.get("spend")
        end

        def spend=(value)
          @backing_store.set("spend", value)
        end

        # Instantiates a new AdSpendInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "accountId" => ->(n) { @backing_store.set("accountId", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdPlatformId.create_from_discriminator_value(pn) })) },
            "campaignId" => ->(n) { @backing_store.set("campaignId", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdPlatformId.create_from_discriminator_value(pn) })) },
            "campaignName" => ->(n) { @backing_store.set("campaignName", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdCampaignName.create_from_discriminator_value(pn) })) },
            "clicks" => ->(n) { @backing_store.set("clicks", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendCount.create_from_discriminator_value(pn) })) },
            "currency" => ->(n) { @backing_store.set("currency", n.get_string_value) },
            "day" => ->(n) { @backing_store.set("day", n.get_date_value) },
            "impressions" => ->(n) { @backing_store.set("impressions", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendCount.create_from_discriminator_value(pn) })) },
            "spend" => ->(n) { @backing_store.set("spend", n.get_string_value) }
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
          writer.write_string_value("currency", @backing_store.get("currency"))
          writer.write_date_value("day", @backing_store.get("day"))
          writer.write_object_value("impressions", @backing_store.get("impressions"))
          writer.write_string_value("spend", @backing_store.get("spend"))
        end
      end
    end
  end
end
