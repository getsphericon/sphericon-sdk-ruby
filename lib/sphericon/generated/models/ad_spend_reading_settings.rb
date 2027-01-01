# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The reading of a Connection's ad spend that is turned on.
      class AdSpendReadingSettings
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

        # Why the last read failed; null once one succeeds.
        def error
          @backing_store.get("error")
        end

        def error=(value)
          @backing_store.set("error", value)
        end

        # When a period was last read whole; null before the first.
        def last_read_at
          @backing_store.get("lastReadAt")
        end

        def last_read_at=(value)
          @backing_store.set("lastReadAt", value)
        end

        # When the next read or try is due; null while the reading waits or is paused.
        def next_read_at
          @backing_store.get("nextReadAt")
        end

        def next_read_at=(value)
          @backing_store.set("nextReadAt", value)
        end

        # While the reading waits for a choice, the first places without one that it met.
        def overlap
          @backing_store.get("overlap")
        end

        def overlap=(value)
          @backing_store.set("overlap", value)
        end

        # Where it stands.
        def state
          @backing_store.get("state")
        end

        def state=(value)
          @backing_store.set("state", value)
        end

        # Instantiates a new AdSpendReadingSettings and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_reading_settings
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendReadingSettings.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "error" => ->(n) { @backing_store.set("error", n.get_enum_value(Sphericon::Generated::Models::SyncRunErrorCode)) },
            "lastReadAt" => ->(n) { @backing_store.set("lastReadAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "nextReadAt" => ->(n) { @backing_store.set("nextReadAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "overlap" => ->(n) { @backing_store.set("overlap", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AdSpendOverlap.create_from_discriminator_value(pn) })) },
            "state" => ->(n) { @backing_store.set("state", n.get_enum_value(Sphericon::Generated::Models::AdSpendReadingState)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("error", @backing_store.get("error"))
          writer.write_object_value("lastReadAt", @backing_store.get("lastReadAt"))
          writer.write_object_value("nextReadAt", @backing_store.get("nextReadAt"))
          writer.write_collection_of_object_values("overlap", @backing_store.get("overlap"))
          writer.write_enum_value("state", @backing_store.get("state"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
