# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A row of the report of campaigns
      class CampaignRow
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

        # The campaign's id at its platform; null when only its name is known, or the row is of no campaign
        def campaign_id
          @backing_store.get("campaignId")
        end

        def campaign_id=(value)
          @backing_store.set("campaignId", value)
        end

        # The campaign's name; null when only its id is known, or the row is of no campaign
        def campaign_name
          @backing_store.get("campaignName")
        end

        def campaign_name=(value)
          @backing_store.set("campaignName", value)
        end

        # How often the ads were clicked, as far as known; null when unknown
        def clicks
          @backing_store.get("clicks")
        end

        def clicks=(value)
          @backing_store.set("clicks", value)
        end

        # Spend ÷ new buyers, in the Reporting currency; null with no new buyer, or unless all the spend is in it
        def cost_of_new_buyer
          @backing_store.get("costOfNewBuyer")
        end

        def cost_of_new_buyer=(value)
          @backing_store.set("costOfNewBuyer", value)
        end

        # How often the ads were shown, as far as known; null when unknown
        def impressions
          @backing_store.get("impressions")
        end

        def impressions=(value)
          @backing_store.set("impressions", value)
        end

        # What a row of the report of campaigns is of
        def kind
          @backing_store.get("kind")
        end

        def kind=(value)
          @backing_store.set("kind", value)
        end

        # Several campaigns have this name, and visits gave it without `utm_id`. What came by it is in the row of thename; with an Order there, `costOfNewBuyer` and `returnOnAdSpend` of all of them are null. Add `utm_id` to the links
        def name_shared
          @backing_store.get("nameShared")
        end

        def name_shared=(value)
          @backing_store.set("nameShared", value)
        end

        # Contacts whose first Order ever was placed in the period
        def new_buyers
          @backing_store.get("newBuyers")
        end

        def new_buyers=(value)
          @backing_store.set("newBuyers", value)
        end

        # Contacts whose first source came in the period
        def new_contacts
          @backing_store.get("newContacts")
        end

        def new_contacts=(value)
          @backing_store.set("newContacts", value)
        end

        # Orders placed in the period, in the Reporting currency
        def orders
          @backing_store.get("orders")
        end

        def orders=(value)
          @backing_store.set("orders", value)
        end

        # The spend may be counted twice on these days; null with none
        def overlap
          @backing_store.get("overlap")
        end

        def overlap=(value)
          @backing_store.set("overlap", value)
        end

        # Revenue ÷ spend; null unless all the spend is in the Reporting currency and above zero
        def return_on_ad_spend
          @backing_store.get("returnOnAdSpend")
        end

        def return_on_ad_spend=(value)
          @backing_store.set("returnOnAdSpend", value)
        end

        # What those Orders came to, less their refunds and cancellations to date, in the Reporting currency
        def revenue
          @backing_store.get("revenue")
        end

        def revenue=(value)
          @backing_store.set("revenue", value)
        end

        # What was spent, by currency. Empty when unknown, which is not zero.
        def spend
          @backing_store.get("spend")
        end

        def spend=(value)
          @backing_store.set("spend", value)
        end

        # Instantiates a new CampaignRow and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a campaign_row
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CampaignRow.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "campaignId" => ->(n) { @backing_store.set("campaignId", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignRowCampaignId.create_from_discriminator_value(pn) })) },
            "campaignName" => ->(n) { @backing_store.set("campaignName", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignRowCampaignName.create_from_discriminator_value(pn) })) },
            "clicks" => ->(n) { @backing_store.set("clicks", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignRowClicks.create_from_discriminator_value(pn) })) },
            "costOfNewBuyer" => ->(n) { @backing_store.set("costOfNewBuyer", n.get_object_value(->(pn) { Sphericon::Generated::Models::MoneyAmount.create_from_discriminator_value(pn) })) },
            "impressions" => ->(n) { @backing_store.set("impressions", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignRowImpressions.create_from_discriminator_value(pn) })) },
            "kind" => ->(n) { @backing_store.set("kind", n.get_enum_value(Sphericon::Generated::Models::CampaignRowKind)) },
            "nameShared" => ->(n) { @backing_store.set("nameShared", n.get_boolean_value) },
            "newBuyers" => ->(n) { @backing_store.set("newBuyers", n.get_number_value) },
            "newContacts" => ->(n) { @backing_store.set("newContacts", n.get_number_value) },
            "orders" => ->(n) { @backing_store.set("orders", n.get_number_value) },
            "overlap" => ->(n) { @backing_store.set("overlap", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignOverlap.create_from_discriminator_value(pn) })) },
            "returnOnAdSpend" => ->(n) { @backing_store.set("returnOnAdSpend", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignRowReturnOnAdSpend.create_from_discriminator_value(pn) })) },
            "revenue" => ->(n) { @backing_store.set("revenue", n.get_string_value) },
            "spend" => ->(n) { @backing_store.set("spend", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::CampaignAmount.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("campaignId", @backing_store.get("campaignId"))
          writer.write_object_value("campaignName", @backing_store.get("campaignName"))
          writer.write_object_value("clicks", @backing_store.get("clicks"))
          writer.write_object_value("costOfNewBuyer", @backing_store.get("costOfNewBuyer"))
          writer.write_object_value("impressions", @backing_store.get("impressions"))
          writer.write_enum_value("kind", @backing_store.get("kind"))
          writer.write_boolean_value("nameShared", @backing_store.get("nameShared"))
          writer.write_number_value("newBuyers", @backing_store.get("newBuyers"))
          writer.write_number_value("newContacts", @backing_store.get("newContacts"))
          writer.write_number_value("orders", @backing_store.get("orders"))
          writer.write_object_value("overlap", @backing_store.get("overlap"))
          writer.write_object_value("returnOnAdSpend", @backing_store.get("returnOnAdSpend"))
          writer.write_string_value("revenue", @backing_store.get("revenue"))
          writer.write_collection_of_object_values("spend", @backing_store.get("spend"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
