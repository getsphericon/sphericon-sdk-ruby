# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One person of the Organization: everything they have in it, and nothing of another. A row with no`userId`, `organizationRole`, `memberships` or `invitations` is an address invited as a Billingmember, a role the console alone gives
      class OrganizationPersonResource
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

        # The person's address, which tells the rows apart
        def email
          @backing_store.get("email")
        end

        def email=(value)
          @backing_store.set("email", value)
        end

        # The Workspaces the person is invited to and has not joined
        def invitations
          @backing_store.get("invitations")
        end

        def invitations=(value)
          @backing_store.set("invitations", value)
        end

        # The Workspaces the person is in, the Deactivated Memberships among them
        def memberships
          @backing_store.get("memberships")
        end

        def memberships=(value)
          @backing_store.set("memberships", value)
        end

        # The person's name; null for an address that is only invited
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The person's role in the Organization; null for most people
        def organization_role
          @backing_store.get("organizationRole")
        end

        def organization_role=(value)
          @backing_store.set("organizationRole", value)
        end

        # The person's User id, which a Deactivation names; null for an address that is only invited
        def user_id
          @backing_store.get("userId")
        end

        def user_id=(value)
          @backing_store.set("userId", value)
        end

        # Instantiates a new OrganizationPersonResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a organization_person_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          OrganizationPersonResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "email" => ->(n) { @backing_store.set("email", n.get_string_value) },
            "invitations" => ->(n) { @backing_store.set("invitations", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::OrganizationPersonInvitation.create_from_discriminator_value(pn) })) },
            "memberships" => ->(n) { @backing_store.set("memberships", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::OrganizationMembershipResource.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_object_value(->(pn) { Sphericon::Generated::Models::OrganizationPersonResourceName.create_from_discriminator_value(pn) })) },
            "organizationRole" => ->(n) { @backing_store.set("organizationRole", n.get_enum_value(Sphericon::Generated::Models::OrganizationPersonOrganizationRole)) },
            "userId" => ->(n) { @backing_store.set("userId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("email", @backing_store.get("email"))
          writer.write_collection_of_object_values("invitations", @backing_store.get("invitations"))
          writer.write_collection_of_object_values("memberships", @backing_store.get("memberships"))
          writer.write_object_value("name", @backing_store.get("name"))
          writer.write_enum_value("organizationRole", @backing_store.get("organizationRole"))
          writer.write_object_value("userId", @backing_store.get("userId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
