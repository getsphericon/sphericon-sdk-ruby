# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One Result of the Workspace's list over the paths of a Split (ADR 0404). It counts Events, notcredited clicks: the live Events the Result's matcher selects, by a person, that had their Contactwhen they were recorded, within the Conversion window after the enrollment left the Split,whatever the enrollment did afterwards. An Event loaded as history, one linked to its Contactlater and an order Event of the tracker count for no path, so the figure may differ from theSummary's
      class AutomationSplitWorkspaceResult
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

        # Each path other than the first against it
        def comparisons
          @backing_store.get("comparisons")
        end

        def comparisons=(value)
          @backing_store.set("comparisons", value)
        end

        # Surrounding spaces are trimmed; a name empty then is refused (400)
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The Split's paths in order, the control first
        def paths
          @backing_store.get("paths")
        end

        def paths=(value)
          @backing_store.set("paths", value)
        end

        # An id: a decimal string
        def result_id
          @backing_store.get("resultId")
        end

        def result_id=(value)
          @backing_store.set("resultId", value)
        end

        # Instantiates a new AutomationSplitWorkspaceResult and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a automation_split_workspace_result
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AutomationSplitWorkspaceResult.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "comparisons" => ->(n) { @backing_store.set("comparisons", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::WorkspaceResultComparison.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "paths" => ->(n) { @backing_store.set("paths", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AutomationSplitResultPath.create_from_discriminator_value(pn) })) },
            "resultId" => ->(n) { @backing_store.set("resultId", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("comparisons", @backing_store.get("comparisons"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_collection_of_object_values("paths", @backing_store.get("paths"))
          writer.write_string_value("resultId", @backing_store.get("resultId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
