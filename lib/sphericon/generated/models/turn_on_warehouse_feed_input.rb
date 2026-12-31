# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      class TurnOnWarehouseFeedInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # How often a Warehouse feed loads its tables.
        def interval
          @backing_store.get("interval")
        end

        def interval=(value)
          @backing_store.set("interval", value)
        end

        # Instantiates a new TurnOnWarehouseFeedInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a turn_on_warehouse_feed_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          TurnOnWarehouseFeedInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "interval" => ->(n) { @backing_store.set("interval", n.get_enum_value(Sphericon::Generated::Models::WarehouseFeedInterval)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("interval", @backing_store.get("interval"))
        end
      end
    end
  end
end
