# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A Workspace an address was not invited to, and why
      class OrganizationSkippedInvitation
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

        # The address, normalized
        def email
          @backing_store.get("email")
        end

        def email=(value)
          @backing_store.set("email", value)
        end

        # Why an address was not invited to a Workspace
        def reason
          @backing_store.get("reason")
        end

        def reason=(value)
          @backing_store.set("reason", value)
        end

        # The Workspace id
        def workspace_id
          @backing_store.get("workspaceId")
        end

        def workspace_id=(value)
          @backing_store.set("workspaceId", value)
        end

        # The Workspace's name
        def workspace_name
          @backing_store.get("workspaceName")
        end

        def workspace_name=(value)
          @backing_store.set("workspaceName", value)
        end

        # Instantiates a new OrganizationSkippedInvitation and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a organization_skipped_invitation
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          OrganizationSkippedInvitation.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "email" => ->(n) { @backing_store.set("email", n.get_string_value) },
            "reason" => ->(n) { @backing_store.set("reason", n.get_enum_value(Sphericon::Generated::Models::OrganizationInvitationSkipReason)) },
            "workspaceId" => ->(n) { @backing_store.set("workspaceId", n.get_string_value) },
            "workspaceName" => ->(n) { @backing_store.set("workspaceName", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("email", @backing_store.get("email"))
          writer.write_enum_value("reason", @backing_store.get("reason"))
          writer.write_string_value("workspaceId", @backing_store.get("workspaceId"))
          writer.write_string_value("workspaceName", @backing_store.get("workspaceName"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
