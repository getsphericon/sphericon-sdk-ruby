# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The undo of a load of ad spend
      class UndoAdSpendLoadInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The `rowsLeft` you read
        def confirmed_rows
          @backing_store.get("confirmedRows")
        end

        def confirmed_rows=(value)
          @backing_store.set("confirmedRows", value)
        end

        # Instantiates a new UndoAdSpendLoadInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a undo_ad_spend_load_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UndoAdSpendLoadInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "confirmedRows" => ->(n) { @backing_store.set("confirmedRows", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_number_value("confirmedRows", @backing_store.get("confirmedRows"))
        end
      end
    end
  end
end
