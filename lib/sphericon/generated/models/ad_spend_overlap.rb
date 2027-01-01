# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A place that holds ad spend of the same campaigns and days.
      class AdSpendOverlap
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel
        include MicrosoftKiotaAbstractions::AdditionalDataHolder

        # The ad account; null for the rows of none.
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

        # The first campaigns, by name, or by id where there is none.
        def campaigns
          @backing_store.get("campaigns")
        end

        def campaigns=(value)
          @backing_store.set("campaigns", value)
        end

        # How many campaigns there are beyond those.
        def more_campaigns
          @backing_store.get("moreCampaigns")
        end

        def more_campaigns=(value)
          @backing_store.set("moreCampaigns", value)
        end

        # Who gave it.
        def origin
          @backing_store.get("origin")
        end

        def origin=(value)
          @backing_store.set("origin", value)
        end

        # Instantiates a new AdSpendOverlap and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_overlap
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendOverlap.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "accountId" => ->(n) { @backing_store.set("accountId", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendOverlapAccountId.create_from_discriminator_value(pn) })) },
            "campaigns" => ->(n) { @backing_store.set("campaigns", n.get_collection_of_primitive_values(String)) },
            "moreCampaigns" => ->(n) { @backing_store.set("moreCampaigns", n.get_number_value) },
            "origin" => ->(n) { @backing_store.set("origin", n.get_enum_value(Sphericon::Generated::Models::AdSpendOrigin)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("accountId", @backing_store.get("accountId"))
          writer.write_collection_of_primitive_values("campaigns", @backing_store.get("campaigns"))
          writer.write_number_value("moreCampaigns", @backing_store.get("moreCampaigns"))
          writer.write_enum_value("origin", @backing_store.get("origin"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
