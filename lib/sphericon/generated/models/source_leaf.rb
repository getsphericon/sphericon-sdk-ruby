# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A test of the kind of the Contact's first or last source (ADR 0425)
      class SourceLeaf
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

        # The kind property
        def kind
          @backing_store.get("kind")
        end

        def kind=(value)
          @backing_store.set("kind", value)
        end

        # The first source or the last
        def position
          @backing_store.get("position")
        end

        def position=(value)
          @backing_store.set("position", value)
        end

        # What it asks of the source's kind
        def test
          @backing_store.get("test")
        end

        def test=(value)
          @backing_store.set("test", value)
        end

        # Instantiates a new SourceLeaf and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a source_leaf
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          SourceLeaf.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "kind" => ->(n) { @backing_store.set("kind", n.get_enum_value(Sphericon::Generated::Models::SourceLeafKind)) },
            "position" => ->(n) { @backing_store.set("position", n.get_enum_value(Sphericon::Generated::Models::SourcePosition)) },
            "test" => ->(n) { @backing_store.set("test", n.get_object_value(->(pn) { Sphericon::Generated::Models::SourceKindTest.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("kind", @backing_store.get("kind"))
          writer.write_enum_value("position", @backing_store.get("position"))
          writer.write_object_value("test", @backing_store.get("test"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
