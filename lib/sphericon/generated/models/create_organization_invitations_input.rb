# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Addresses to invite into several Workspaces of the Organization at once
      class CreateOrganizationInvitationsInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The addresses to invite
        def emails
          @backing_store.get("emails")
        end

        def emails=(value)
          @backing_store.set("emails", value)
        end

        # The Workspaces, with a Role in each. A Workspace named twice counts once
        def workspaces
          @backing_store.get("workspaces")
        end

        def workspaces=(value)
          @backing_store.set("workspaces", value)
        end

        # Instantiates a new CreateOrganizationInvitationsInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a create_organization_invitations_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CreateOrganizationInvitationsInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "emails" => ->(n) { @backing_store.set("emails", n.get_collection_of_primitive_values(String)) },
            "workspaces" => ->(n) { @backing_store.set("workspaces", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::OrganizationInvitationWorkspaceInput.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_primitive_values("emails", @backing_store.get("emails"))
          writer.write_collection_of_object_values("workspaces", @backing_store.get("workspaces"))
        end
      end
    end
  end
end
