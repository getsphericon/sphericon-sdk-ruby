# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One Result's figure
      class WorkspaceResultNamedFigure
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

        # Surrounding spaces are trimmed; a name empty then is refused (400)
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # Share of tracked messages with one (0-1)
        def rate
          @backing_store.get("rate")
        end

        def rate=(value)
          @backing_store.set("rate", value)
        end

        # An id: a decimal string
        def result_id
          @backing_store.get("resultId")
        end

        def result_id=(value)
          @backing_store.set("resultId", value)
        end

        # Instantiates a new WorkspaceResultNamedFigure and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a workspace_result_named_figure
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WorkspaceResultNamedFigure.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "count" => ->(n) { @backing_store.set("count", n.get_number_value) },
            "counting" => ->(n) { @backing_store.set("counting", n.get_object_value(->(pn) { Sphericon::Generated::Models::WorkspaceResultNamedFigureCounting.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "rate" => ->(n) { @backing_store.set("rate", n.get_float_value) },
            "resultId" => ->(n) { @backing_store.set("resultId", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_number_value("count", @backing_store.get("count"))
          writer.write_object_value("counting", @backing_store.get("counting"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_float_value("rate", @backing_store.get("rate"))
          writer.write_string_value("resultId", @backing_store.get("resultId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
