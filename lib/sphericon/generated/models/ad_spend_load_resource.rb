# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One load of a CSV file of ad spend, which a member made in the app. A row is of the load that gave itlast, also when the values were the same, so a later file takes over the rows it has in common with anearlier one
      class AdSpendLoadResource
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

        # When the file was loaded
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

        # The name of the member who loaded the file; null once they left the workspace
        def loaded_by
          @backing_store.get("loadedBy")
        end

        def loaded_by=(value)
          @backing_store.set("loadedBy", value)
        end

        # How many of `rowsLeft` took the place of a row that was there before. An undo does not bring it back
        def replaced_rows
          @backing_store.get("replacedRows")
        end

        def replaced_rows=(value)
          @backing_store.set("replacedRows", value)
        end

        # How many rows the file gave
        def row_count
          @backing_store.get("rowCount")
        end

        def row_count=(value)
          @backing_store.set("rowCount", value)
        end

        # How many rows are still of this load: what an undo deletes
        def rows_left
          @backing_store.get("rowsLeft")
        end

        def rows_left=(value)
          @backing_store.set("rowsLeft", value)
        end

        # Instantiates a new AdSpendLoadResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_load_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendLoadResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "createdAt" => ->(n) { @backing_store.set("createdAt", n.get_date_time_value) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "loadedBy" => ->(n) { @backing_store.set("loadedBy", n.get_object_value(->(pn) { Sphericon::Generated::Models::AdSpendLoadResourceLoadedBy.create_from_discriminator_value(pn) })) },
            "replacedRows" => ->(n) { @backing_store.set("replacedRows", n.get_number_value) },
            "rowCount" => ->(n) { @backing_store.set("rowCount", n.get_number_value) },
            "rowsLeft" => ->(n) { @backing_store.set("rowsLeft", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_date_time_value("createdAt", @backing_store.get("createdAt"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_object_value("loadedBy", @backing_store.get("loadedBy"))
          writer.write_number_value("replacedRows", @backing_store.get("replacedRows"))
          writer.write_number_value("rowCount", @backing_store.get("rowCount"))
          writer.write_number_value("rowsLeft", @backing_store.get("rowsLeft"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
