# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A Result of the Workspace's Results list: a name and the Events it counts, such as a trial startedor a lesson finished
      class WorkspaceResultResource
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

        # Share (0-1) of the past counted while a new or changed matcher is counted over it: every figure of the Result is partial until this is null
        def counting
          @backing_store.get("counting")
        end

        def counting=(value)
          @backing_store.set("counting", value)
        end

        # Creation timestamp
        def created_at
          @backing_store.get("createdAt")
        end

        def created_at=(value)
          @backing_store.set("createdAt", value)
        end

        # Unique identifier
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # The Events the Result counts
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

        # The revision of the state this answer shows, which is also the `ETag` of a read or a write of this Result: an update names it in `If-Match`
        def revision
          @backing_store.get("revision")
        end

        def revision=(value)
          @backing_store.set("revision", value)
        end

        # Last update timestamp
        def updated_at
          @backing_store.get("updatedAt")
        end

        def updated_at=(value)
          @backing_store.set("updatedAt", value)
        end

        # Instantiates a new WorkspaceResultResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a workspace_result_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WorkspaceResultResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "counting" => ->(n) { @backing_store.set("counting", n.get_object_value(->(pn) { Sphericon::Generated::Models::WorkspaceResultResourceCounting.create_from_discriminator_value(pn) })) },
            "createdAt" => ->(n) { @backing_store.set("createdAt", n.get_date_time_value) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "matcher" => ->(n) { @backing_store.set("matcher", n.get_object_value(->(pn) { Sphericon::Generated::Models::ResultMatcher.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "revision" => ->(n) { @backing_store.set("revision", n.get_number_value) },
            "updatedAt" => ->(n) { @backing_store.set("updatedAt", n.get_date_time_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("counting", @backing_store.get("counting"))
          writer.write_date_time_value("createdAt", @backing_store.get("createdAt"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_object_value("matcher", @backing_store.get("matcher"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_number_value("revision", @backing_store.get("revision"))
          writer.write_date_time_value("updatedAt", @backing_store.get("updatedAt"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
