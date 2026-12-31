# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One table of a Warehouse feed. Each is loaded on its own, so one that fails does not stop the others.
      class WarehouseFeedTable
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

        # Why the last load failed; null once one succeeds. It is tried again after a pause that grows with the failures in a row, up to the interval of the feed.
        def error
          @backing_store.get("error")
        end

        def error=(value)
          @backing_store.set("error", value)
        end

        # The table has everything written up to this time; null until the first load ends.
        def last_loaded_at
          @backing_store.get("lastLoadedAt")
        end

        def last_loaded_at=(value)
          @backing_store.set("lastLoadedAt", value)
        end

        # A table of a Warehouse feed, by the name it has in the customer's database.
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # When the load of the interval goes on or the next one starts, or a failed one is tried again; null for a table that stopped. A load asked for does not move it.
        def next_load_at
          @backing_store.get("nextLoadAt")
        end

        def next_load_at=(value)
          @backing_store.set("nextLoadAt", value)
        end

        # Why everything is loaded again; null unless the state is `again`.
        def start_over_reason
          @backing_store.get("startOverReason")
        end

        def start_over_reason=(value)
          @backing_store.set("startOverReason", value)
        end

        # How far a table has come: `first` until the whole history is in it, then `following`. `again` while everything is loaded into a new table that then takes the place of this one: until then this one stays as it was, or is absent if it was dropped.
        def state
          @backing_store.get("state")
        end

        def state=(value)
          @backing_store.set("state", value)
        end

        # When the loads stopped at a failure no other try mends, such as a refused password or a missing right; null while they go on. They go on once the Connection is authorized again.
        def stopped_at
          @backing_store.get("stoppedAt")
        end

        def stopped_at=(value)
          @backing_store.set("stoppedAt", value)
        end

        # Instantiates a new WarehouseFeedTable and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a warehouse_feed_table
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WarehouseFeedTable.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "error" => ->(n) { @backing_store.set("error", n.get_enum_value(Sphericon::Generated::Models::SyncRunErrorCode)) },
            "lastLoadedAt" => ->(n) { @backing_store.set("lastLoadedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_enum_value(Sphericon::Generated::Models::WarehouseFeedTableName)) },
            "nextLoadAt" => ->(n) { @backing_store.set("nextLoadAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "startOverReason" => ->(n) { @backing_store.set("startOverReason", n.get_enum_value(Sphericon::Generated::Models::WarehouseFeedStartOverReason)) },
            "state" => ->(n) { @backing_store.set("state", n.get_enum_value(Sphericon::Generated::Models::WarehouseFeedLoadState)) },
            "stoppedAt" => ->(n) { @backing_store.set("stoppedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("error", @backing_store.get("error"))
          writer.write_object_value("lastLoadedAt", @backing_store.get("lastLoadedAt"))
          writer.write_enum_value("name", @backing_store.get("name"))
          writer.write_object_value("nextLoadAt", @backing_store.get("nextLoadAt"))
          writer.write_enum_value("startOverReason", @backing_store.get("startOverReason"))
          writer.write_enum_value("state", @backing_store.get("state"))
          writer.write_object_value("stoppedAt", @backing_store.get("stoppedAt"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
