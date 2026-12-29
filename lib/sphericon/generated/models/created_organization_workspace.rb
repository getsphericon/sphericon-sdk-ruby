# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The new Workspace, with the API token that was asked for
      class CreatedOrganizationWorkspace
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

        # The API token of the new Workspace with its secret, shown once; null when none was asked for
        def api_token
          @backing_store.get("apiToken")
        end

        def api_token=(value)
          @backing_store.set("apiToken", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # When the Workspace was created
        def created_at
          @backing_store.get("createdAt")
        end

        def created_at=(value)
          @backing_store.set("createdAt", value)
        end

        # When it was deleted; null while it is live
        def discarded_at
          @backing_store.get("discardedAt")
        end

        def discarded_at=(value)
          @backing_store.set("discardedAt", value)
        end

        # When the data of a deleted Workspace will be erased; null while it is live
        def erase_at
          @backing_store.get("eraseAt")
        end

        def erase_at=(value)
          @backing_store.set("eraseAt", value)
        end

        # The Workspace id
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # The Workspace's name
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The revision of the Workspace this answer shows (ADR 0119): a rename names it in `If-Match`
        def revision
          @backing_store.get("revision")
        end

        def revision=(value)
          @backing_store.set("revision", value)
        end

        # When it was suspended; null while it is not
        def suspended_at
          @backing_store.get("suspendedAt")
        end

        def suspended_at=(value)
          @backing_store.set("suspendedAt", value)
        end

        # Instantiates a new CreatedOrganizationWorkspace and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a created_organization_workspace
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CreatedOrganizationWorkspace.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "apiToken" => ->(n) { @backing_store.set("apiToken", n.get_object_value(->(pn) { Sphericon::Generated::Models::CreateApiTokenResponse.create_from_discriminator_value(pn) })) },
            "createdAt" => ->(n) { @backing_store.set("createdAt", n.get_date_time_value) },
            "discardedAt" => ->(n) { @backing_store.set("discardedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "eraseAt" => ->(n) { @backing_store.set("eraseAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "revision" => ->(n) { @backing_store.set("revision", n.get_number_value) },
            "suspendedAt" => ->(n) { @backing_store.set("suspendedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("apiToken", @backing_store.get("apiToken"))
          writer.write_date_time_value("createdAt", @backing_store.get("createdAt"))
          writer.write_object_value("discardedAt", @backing_store.get("discardedAt"))
          writer.write_object_value("eraseAt", @backing_store.get("eraseAt"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_number_value("revision", @backing_store.get("revision"))
          writer.write_object_value("suspendedAt", @backing_store.get("suspendedAt"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
