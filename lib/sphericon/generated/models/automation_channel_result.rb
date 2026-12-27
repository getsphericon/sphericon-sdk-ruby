# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One Result's figure over one Channel's messages
      class AutomationChannelResult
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

        # A Channel a Contact has a Channel state on
        def channel
          @backing_store.get("channel")
        end

        def channel=(value)
          @backing_store.set("channel", value)
        end

        # Credited Events
        def count
          @backing_store.get("count")
        end

        def count=(value)
          @backing_store.set("count", value)
        end

        # Share of the past credited, while partial
        def counting
          @backing_store.get("counting")
        end

        def counting=(value)
          @backing_store.set("counting", value)
        end

        # Share of tracked messages with one (0-1)
        def rate
          @backing_store.get("rate")
        end

        def rate=(value)
          @backing_store.set("rate", value)
        end

        # Instantiates a new AutomationChannelResult and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a automation_channel_result
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AutomationChannelResult.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "channel" => ->(n) { @backing_store.set("channel", n.get_enum_value(Sphericon::Generated::Models::ChannelStateChannel)) },
            "count" => ->(n) { @backing_store.set("count", n.get_number_value) },
            "counting" => ->(n) { @backing_store.set("counting", n.get_object_value(->(pn) { Sphericon::Generated::Models::AutomationChannelResultCounting.create_from_discriminator_value(pn) })) },
            "rate" => ->(n) { @backing_store.set("rate", n.get_float_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("channel", @backing_store.get("channel"))
          writer.write_number_value("count", @backing_store.get("count"))
          writer.write_object_value("counting", @backing_store.get("counting"))
          writer.write_float_value("rate", @backing_store.get("rate"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
