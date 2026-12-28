# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The Provider limit a `scheduledBroadcastOverProviderLimit` item is about
      class AttentionProviderLimit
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

        # The Connection the Broadcast goes through
        def connection_id
          @backing_store.get("connectionId")
        end

        def connection_id=(value)
          @backing_store.set("connectionId", value)
        end

        # The Connection's name
        def connection_name
          @backing_store.get("connectionName")
        end

        def connection_name=(value)
          @backing_store.set("connectionName", value)
        end

        # The messages per 24 hours its Provider limit lets broadcasts send
        def per_day
          @backing_store.get("perDay")
        end

        def per_day=(value)
          @backing_store.set("perDay", value)
        end

        # Instantiates a new AttentionProviderLimit and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a attention_provider_limit
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AttentionProviderLimit.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "connectionId" => ->(n) { @backing_store.set("connectionId", n.get_string_value) },
            "connectionName" => ->(n) { @backing_store.set("connectionName", n.get_string_value) },
            "perDay" => ->(n) { @backing_store.set("perDay", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("connectionId", @backing_store.get("connectionId"))
          writer.write_string_value("connectionName", @backing_store.get("connectionName"))
          writer.write_number_value("perDay", @backing_store.get("perDay"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
