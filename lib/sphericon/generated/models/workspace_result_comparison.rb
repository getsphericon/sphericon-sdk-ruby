# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A path of a Split against the first on one Result. It has no status and no direction: no Resultis called significant, since among many comparisons some differ by chance (ADR 0404)
      class WorkspaceResultComparison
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

        # The first path of the Split
        def control
          @backing_store.get("control")
        end

        def control=(value)
          @backing_store.set("control", value)
        end

        # The path's share minus the control's
        def difference
          @backing_store.get("difference")
        end

        def difference=(value)
          @backing_store.set("difference", value)
        end

        # The lower bound of the true difference, at the level the Split's other figures share (a Resultis not one of the comparisons that level is divided over; with no other figure it is dividedover the paths compared with the first); absent while the interval has no width to give
        def lower
          @backing_store.get("lower")
        end

        def lower=(value)
          @backing_store.set("lower", value)
        end

        # The path compared with it
        def path
          @backing_store.get("path")
        end

        def path=(value)
          @backing_store.set("path", value)
        end

        # The upper bound of the true difference, absent as `lower` is
        def upper
          @backing_store.get("upper")
        end

        def upper=(value)
          @backing_store.set("upper", value)
        end

        # Instantiates a new WorkspaceResultComparison and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a workspace_result_comparison
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WorkspaceResultComparison.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "control" => ->(n) { @backing_store.set("control", n.get_object_value(->(pn) { Sphericon::Generated::Models::ComparedPath.create_from_discriminator_value(pn) })) },
            "difference" => ->(n) { @backing_store.set("difference", n.get_float_value) },
            "lower" => ->(n) { @backing_store.set("lower", n.get_float_value) },
            "path" => ->(n) { @backing_store.set("path", n.get_object_value(->(pn) { Sphericon::Generated::Models::ComparedPath.create_from_discriminator_value(pn) })) },
            "upper" => ->(n) { @backing_store.set("upper", n.get_float_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("control", @backing_store.get("control"))
          writer.write_float_value("difference", @backing_store.get("difference"))
          writer.write_float_value("lower", @backing_store.get("lower"))
          writer.write_object_value("path", @backing_store.get("path"))
          writer.write_float_value("upper", @backing_store.get("upper"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
