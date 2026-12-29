# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A Workspace to create in the Organization
      class CreateOrganizationWorkspaceInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # One API token of the new Workspace, returned in this answer alone. It may hold any scope but`mcp:persistent_approval`. No operation makes a token for a Workspace that exists
        def api_token
          @backing_store.get("apiToken")
        end

        def api_token=(value)
          @backing_store.set("apiToken", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The Workspace's name
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The Organization Owner who becomes its Owner. Without one it is the person who made the token,while they are an Organization Owner, and otherwise the oldest Organization Owner
        def owner_email
          @backing_store.get("ownerEmail")
        end

        def owner_email=(value)
          @backing_store.set("ownerEmail", value)
        end

        # Instantiates a new CreateOrganizationWorkspaceInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a create_organization_workspace_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CreateOrganizationWorkspaceInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "apiToken" => ->(n) { @backing_store.set("apiToken", n.get_object_value(->(pn) { Sphericon::Generated::Models::CreateApiTokenInput.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "ownerEmail" => ->(n) { @backing_store.set("ownerEmail", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("apiToken", @backing_store.get("apiToken"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_string_value("ownerEmail", @backing_store.get("ownerEmail"))
        end
      end
    end
  end
end
