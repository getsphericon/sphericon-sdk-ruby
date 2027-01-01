# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The days more than one origin holds spend of a campaign for, which is added up
      class CampaignOverlap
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

        # Runs of days without a gap
        def days
          @backing_store.get("days")
        end

        def days=(value)
          @backing_store.set("days", value)
        end

        # The origins property
        def origins
          @backing_store.get("origins")
        end

        def origins=(value)
          @backing_store.set("origins", value)
        end

        # Instantiates a new CampaignOverlap and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a campaign_overlap
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CampaignOverlap.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "days" => ->(n) { @backing_store.set("days", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AnalyticsDays.create_from_discriminator_value(pn) })) },
            "origins" => ->(n) { @backing_store.set("origins", n.get_collection_of_enum_values(Sphericon::Generated::Models::AdSpendOrigin)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("days", @backing_store.get("days"))
          writer.write_collection_of_enum_values("origins", @backing_store.get("origins"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
