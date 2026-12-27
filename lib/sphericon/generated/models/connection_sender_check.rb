# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What a check found of one sender of the account
      class ConnectionSenderCheck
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

        # Whether the sender can send: `unavailable` for a number that is not connected, or one the Provider refuses
        def availability
          @backing_store.get("availability")
        end

        def availability=(value)
          @backing_store.set("availability", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # An id: a decimal string
        def integration_id
          @backing_store.get("integrationId")
        end

        def integration_id=(value)
          @backing_store.set("integrationId", value)
        end

        # Why it cannot, when the Provider says
        def issue
          @backing_store.get("issue")
        end

        def issue=(value)
          @backing_store.set("issue", value)
        end

        # The Integration's name
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The recipients a day the Provider allows the account this sender belongs to; null when it reports none
        def per_day
          @backing_store.get("perDay")
        end

        def per_day=(value)
          @backing_store.set("perDay", value)
        end

        # The messages a second the Provider takes through this sender; null when it reports none
        def per_second
          @backing_store.get("perSecond")
        end

        def per_second=(value)
          @backing_store.set("perSecond", value)
        end

        # Instantiates a new ConnectionSenderCheck and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a connection_sender_check
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          ConnectionSenderCheck.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "availability" => ->(n) { @backing_store.set("availability", n.get_enum_value(Sphericon::Generated::Models::ConnectionCheckState)) },
            "integrationId" => ->(n) { @backing_store.set("integrationId", n.get_string_value) },
            "issue" => ->(n) { @backing_store.set("issue", n.get_enum_value(Sphericon::Generated::Models::ConnectionCheckIssue)) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "perDay" => ->(n) { @backing_store.set("perDay", n.get_object_value(->(pn) { Sphericon::Generated::Models::ConnectionSenderCheckPerDay.create_from_discriminator_value(pn) })) },
            "perSecond" => ->(n) { @backing_store.set("perSecond", n.get_object_value(->(pn) { Sphericon::Generated::Models::ConnectionSenderCheckPerSecond.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("availability", @backing_store.get("availability"))
          writer.write_string_value("integrationId", @backing_store.get("integrationId"))
          writer.write_enum_value("issue", @backing_store.get("issue"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_object_value("perDay", @backing_store.get("perDay"))
          writer.write_object_value("perSecond", @backing_store.get("perSecond"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
