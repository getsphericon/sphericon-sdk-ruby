# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What campaigns cost and brought in the period
      class CampaignFigures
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

        # How often the ads were clicked, as far as known; null when unknown
        def clicks
          @backing_store.get("clicks")
        end

        def clicks=(value)
          @backing_store.set("clicks", value)
        end

        # How often the ads were shown, as far as known; null when unknown
        def impressions
          @backing_store.get("impressions")
        end

        def impressions=(value)
          @backing_store.set("impressions", value)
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

        # Instantiates a new CampaignFigures and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a campaign_figures
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CampaignFigures.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "clicks" => ->(n) { @backing_store.set("clicks", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignFiguresClicks.create_from_discriminator_value(pn) })) },
            "impressions" => ->(n) { @backing_store.set("impressions", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignFiguresImpressions.create_from_discriminator_value(pn) })) },
            "newBuyers" => ->(n) { @backing_store.set("newBuyers", n.get_number_value) },
            "newContacts" => ->(n) { @backing_store.set("newContacts", n.get_number_value) },
            "orders" => ->(n) { @backing_store.set("orders", n.get_number_value) },
            "revenue" => ->(n) { @backing_store.set("revenue", n.get_string_value) },
            "spend" => ->(n) { @backing_store.set("spend", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::CampaignAmount.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("clicks", @backing_store.get("clicks"))
          writer.write_object_value("impressions", @backing_store.get("impressions"))
          writer.write_number_value("newBuyers", @backing_store.get("newBuyers"))
          writer.write_number_value("newContacts", @backing_store.get("newContacts"))
          writer.write_number_value("orders", @backing_store.get("orders"))
          writer.write_string_value("revenue", @backing_store.get("revenue"))
          writer.write_collection_of_object_values("spend", @backing_store.get("spend"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
