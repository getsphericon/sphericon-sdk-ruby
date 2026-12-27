# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One Result of the Workspace's list. A credit says which message was clicked before the Event,not that it caused it.
      class AnalyticsResult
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

        # Their credited counts add up to `credited`
        def channels
          @backing_store.get("channels")
        end

        def channels=(value)
          @backing_store.set("channels", value)
        end

        # Share of the past credited, while partial
        def counting
          @backing_store.get("counting")
        end

        def counting=(value)
          @backing_store.set("counting", value)
        end

        # The Events of one Result over some Report days: a count is by the day of the Event
        def current
          @backing_store.get("current")
        end

        def current=(value)
          @backing_store.set("current", value)
        end

        # Surrounding spaces are trimmed; a name empty then is refused (400)
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The Events of one Result over some Report days: a count is by the day of the Event
        def previous
          @backing_store.get("previous")
        end

        def previous=(value)
          @backing_store.set("previous", value)
        end

        # An id: a decimal string
        def result_id
          @backing_store.get("resultId")
        end

        def result_id=(value)
          @backing_store.set("resultId", value)
        end

        # The period by `interval`, oldest first; absent without `interval`
        def series
          @backing_store.get("series")
        end

        def series=(value)
          @backing_store.set("series", value)
        end

        # Instantiates a new AnalyticsResult and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a analytics_result
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AnalyticsResult.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "channels" => ->(n) { @backing_store.set("channels", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AnalyticsResultChannel.create_from_discriminator_value(pn) })) },
            "counting" => ->(n) { @backing_store.set("counting", n.get_object_value(->(pn) { Sphericon::Generated::Models::AnalyticsResultCounting.create_from_discriminator_value(pn) })) },
            "current" => ->(n) { @backing_store.set("current", n.get_object_value(->(pn) { Sphericon::Generated::Models::AnalyticsResultCounts.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "previous" => ->(n) { @backing_store.set("previous", n.get_object_value(->(pn) { Sphericon::Generated::Models::AnalyticsResultCounts.create_from_discriminator_value(pn) })) },
            "resultId" => ->(n) { @backing_store.set("resultId", n.get_string_value) },
            "series" => ->(n) { @backing_store.set("series", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AnalyticsResultCounts.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("channels", @backing_store.get("channels"))
          writer.write_object_value("counting", @backing_store.get("counting"))
          writer.write_object_value("current", @backing_store.get("current"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_object_value("previous", @backing_store.get("previous"))
          writer.write_string_value("resultId", @backing_store.get("resultId"))
          writer.write_collection_of_object_values("series", @backing_store.get("series"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
