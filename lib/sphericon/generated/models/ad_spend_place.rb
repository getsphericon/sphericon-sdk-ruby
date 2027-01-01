# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A place that spend was given in, as `overlap` names it.
      class AdSpendPlace
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # The ad account; null for the rows of none.
        def account_id
          @backing_store.get("accountId")
        end

        def account_id=(value)
          @backing_store.set("accountId", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # Who gave it.
        def origin
          @backing_store.get("origin")
        end

        def origin=(value)
          @backing_store.set("origin", value)
        end

        # Instantiates a new AdSpendPlace and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_place
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendPlace.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "accountId" => ->(n) { @backing_store.set("accountId", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdPlatformId.create_from_discriminator_value(pn) })) },
            "origin" => ->(n) { @backing_store.set("origin", n.get_enum_value(Sphericon::Generated::Models::AdSpendOrigin)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("accountId", @backing_store.get("accountId"))
          writer.write_enum_value("origin", @backing_store.get("origin"))
        end
      end
    end
  end
end
