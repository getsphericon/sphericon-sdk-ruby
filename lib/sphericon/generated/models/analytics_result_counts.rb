# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The Events of one Result over some Report days: a count is by the day of the Event
      class AnalyticsResultCounts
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

        # Those of them that followed a click of a message
        def credited
          @backing_store.get("credited")
        end

        def credited=(value)
          @backing_store.set("credited", value)
        end

        # The first Report day, `YYYY-MM-DD`
        def from
          @backing_store.get("from")
        end

        def from=(value)
          @backing_store.set("from", value)
        end

        # The last Report day, included
        def to
          @backing_store.get("to")
        end

        def to=(value)
          @backing_store.set("to", value)
        end

        # Events that matched the Result, credited to a message or not
        def total
          @backing_store.get("total")
        end

        def total=(value)
          @backing_store.set("total", value)
        end

        # Instantiates a new AnalyticsResultCounts and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a analytics_result_counts
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AnalyticsResultCounts.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "credited" => ->(n) { @backing_store.set("credited", n.get_number_value) },
            "from" => ->(n) { @backing_store.set("from", n.get_string_value) },
            "to" => ->(n) { @backing_store.set("to", n.get_string_value) },
            "total" => ->(n) { @backing_store.set("total", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_number_value("credited", @backing_store.get("credited"))
          writer.write_string_value("from", @backing_store.get("from"))
          writer.write_string_value("to", @backing_store.get("to"))
          writer.write_number_value("total", @backing_store.get("total"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
