# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What one Channel's messages led to. The count is by the day of the Event, the rate is of thetracked messages sent on those days, whenever the Event came: do not divide one by the other.
      class AnalyticsResultChannel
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

        # A Channel a Result's figures are split by
        def channel
          @backing_store.get("channel")
        end

        def channel=(value)
          @backing_store.set("channel", value)
        end

        # A report's figure of one Result over its messages (ADR 0404)
        def current
          @backing_store.get("current")
        end

        def current=(value)
          @backing_store.set("current", value)
        end

        # A report's figure of one Result over its messages (ADR 0404)
        def previous
          @backing_store.get("previous")
        end

        def previous=(value)
          @backing_store.set("previous", value)
        end

        # The previousTracked property
        def previous_tracked
          @backing_store.get("previousTracked")
        end

        def previous_tracked=(value)
          @backing_store.set("previousTracked", value)
        end

        # Tracked messages sent in the period: the rate's denominator
        def tracked
          @backing_store.get("tracked")
        end

        def tracked=(value)
          @backing_store.set("tracked", value)
        end

        # Instantiates a new AnalyticsResultChannel and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a analytics_result_channel
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AnalyticsResultChannel.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "channel" => ->(n) { @backing_store.set("channel", n.get_enum_value(Sphericon::Generated::Models::AnalyticsResultChannelName)) },
            "current" => ->(n) { @backing_store.set("current", n.get_object_value(->(pn) { Sphericon::Generated::Models::WorkspaceResultFigure.create_from_discriminator_value(pn) })) },
            "previous" => ->(n) { @backing_store.set("previous", n.get_object_value(->(pn) { Sphericon::Generated::Models::WorkspaceResultFigure.create_from_discriminator_value(pn) })) },
            "previousTracked" => ->(n) { @backing_store.set("previousTracked", n.get_number_value) },
            "tracked" => ->(n) { @backing_store.set("tracked", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("channel", @backing_store.get("channel"))
          writer.write_object_value("current", @backing_store.get("current"))
          writer.write_object_value("previous", @backing_store.get("previous"))
          writer.write_number_value("previousTracked", @backing_store.get("previousTracked"))
          writer.write_number_value("tracked", @backing_store.get("tracked"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
