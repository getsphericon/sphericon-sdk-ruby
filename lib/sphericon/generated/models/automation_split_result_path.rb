# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The counted enrollments of one path of a Split whose contact had a Result
      class AutomationSplitResultPath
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

        # Enrollments among the path's counted ones whose contact had the Result within the Conversionwindow after leaving the Split, each once however many times it happened
        def conversions
          @backing_store.get("conversions")
        end

        def conversions=(value)
          @backing_store.set("conversions", value)
        end

        # The path's id, the same in every version that has it
        def path_id
          @backing_store.get("pathId")
        end

        def path_id=(value)
          @backing_store.set("pathId", value)
        end

        # Instantiates a new AutomationSplitResultPath and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a automation_split_result_path
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AutomationSplitResultPath.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "conversions" => ->(n) { @backing_store.set("conversions", n.get_number_value) },
            "pathId" => ->(n) { @backing_store.set("pathId", n.get_guid_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_number_value("conversions", @backing_store.get("conversions"))
          writer.write_guid_value("pathId", @backing_store.get("pathId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
