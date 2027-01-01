# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Request body for settling an overlap of ad spend.
      class SettleAdSpendOverlapInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # What becomes of the given spend.
        def choice
          @backing_store.get("choice")
        end

        def choice=(value)
          @backing_store.set("choice", value)
        end

        # Every place of `overlap` as you read it, in any order.
        def places
          @backing_store.get("places")
        end

        def places=(value)
          @backing_store.set("places", value)
        end

        # Instantiates a new SettleAdSpendOverlapInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a settle_ad_spend_overlap_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          SettleAdSpendOverlapInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "choice" => ->(n) { @backing_store.set("choice", n.get_enum_value(Sphericon::Generated::Models::AdSpendOverlapChoice)) },
            "places" => ->(n) { @backing_store.set("places", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AdSpendPlace.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("choice", @backing_store.get("choice"))
          writer.write_collection_of_object_values("places", @backing_store.get("places"))
        end
      end
    end
  end
end
