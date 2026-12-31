# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A Warehouse feed that is turned on (ADR 0417).
      class WarehouseFeedSettings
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

        # How often a Warehouse feed loads its tables.
        def interval
          @backing_store.get("interval")
        end

        def interval=(value)
          @backing_store.set("interval", value)
        end

        # Whether a load is under way, about to start or put off for a while.
        def loading
          @backing_store.get("loading")
        end

        def loading=(value)
          @backing_store.set("loading", value)
        end

        # Whether a Warehouse feed loads: `paused` when a Member paused it, and while its Connection is paused.
        def state
          @backing_store.get("state")
        end

        def state=(value)
          @backing_store.set("state", value)
        end

        # The tables property
        def tables
          @backing_store.get("tables")
        end

        def tables=(value)
          @backing_store.set("tables", value)
        end

        # Instantiates a new WarehouseFeedSettings and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a warehouse_feed_settings
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WarehouseFeedSettings.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "interval" => ->(n) { @backing_store.set("interval", n.get_enum_value(Sphericon::Generated::Models::WarehouseFeedInterval)) },
            "loading" => ->(n) { @backing_store.set("loading", n.get_boolean_value) },
            "state" => ->(n) { @backing_store.set("state", n.get_enum_value(Sphericon::Generated::Models::WarehouseFeedState)) },
            "tables" => ->(n) { @backing_store.set("tables", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::WarehouseFeedTable.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("interval", @backing_store.get("interval"))
          writer.write_boolean_value("loading", @backing_store.get("loading"))
          writer.write_enum_value("state", @backing_store.get("state"))
          writer.write_collection_of_object_values("tables", @backing_store.get("tables"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
