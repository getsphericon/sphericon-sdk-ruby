# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What an invite came to: one Invitation for each address invited somewhere, and each Workspace anaddress was skipped for
      class CreatedOrganizationInvitations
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

        # The invitations property
        def invitations
          @backing_store.get("invitations")
        end

        def invitations=(value)
          @backing_store.set("invitations", value)
        end

        # The skipped property
        def skipped
          @backing_store.get("skipped")
        end

        def skipped=(value)
          @backing_store.set("skipped", value)
        end

        # Instantiates a new CreatedOrganizationInvitations and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a created_organization_invitations
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CreatedOrganizationInvitations.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "invitations" => ->(n) { @backing_store.set("invitations", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::OrganizationInvitationResource.create_from_discriminator_value(pn) })) },
            "skipped" => ->(n) { @backing_store.set("skipped", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::OrganizationSkippedInvitation.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("invitations", @backing_store.get("invitations"))
          writer.write_collection_of_object_values("skipped", @backing_store.get("skipped"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
