# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Request body for adding a Result, which goes after the others
      class CreateWorkspaceResultInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The Events the Result counts: an Event action, narrowed if wanted by a `filter` on the Event'sproperties. A customer action may be one the Workspace has not recorded yet. A click, an open, adelivery, a reply and any other Event about a message cannot be a Result. An order Event of thetracker is never counted.
        def matcher
          @backing_store.get("matcher")
        end

        def matcher=(value)
          @backing_store.set("matcher", value)
        end

        # The name a report shows the Result under; unique within the list
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # Instantiates a new CreateWorkspaceResultInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a create_workspace_result_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CreateWorkspaceResultInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "matcher" => ->(n) { @backing_store.set("matcher", n.get_object_value(->(pn) { Sphericon::Generated::Models::ResultMatcherInput.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("matcher", @backing_store.get("matcher"))
          writer.write_string_value("name", @backing_store.get("name"))
        end
      end
    end
  end
end
