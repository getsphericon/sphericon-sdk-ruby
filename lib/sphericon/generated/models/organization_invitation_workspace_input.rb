# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A Workspace to invite into, and the Role there
      class OrganizationInvitationWorkspaceInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The Role the Invitation gives there
        def role
          @backing_store.get("role")
        end

        def role=(value)
          @backing_store.set("role", value)
        end

        # The Workspace id
        def workspace_id
          @backing_store.get("workspaceId")
        end

        def workspace_id=(value)
          @backing_store.set("workspaceId", value)
        end

        # Instantiates a new OrganizationInvitationWorkspaceInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a organization_invitation_workspace_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          OrganizationInvitationWorkspaceInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "role" => ->(n) { @backing_store.set("role", n.get_enum_value(Sphericon::Generated::Models::OrganizationGrantedRole)) },
            "workspaceId" => ->(n) { @backing_store.set("workspaceId", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("role", @backing_store.get("role"))
          writer.write_string_value("workspaceId", @backing_store.get("workspaceId"))
        end
      end
    end
  end
end
