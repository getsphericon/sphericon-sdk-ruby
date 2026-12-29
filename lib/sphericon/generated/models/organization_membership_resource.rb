# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A person's Membership in one Workspace of the Organization
      class OrganizationMembershipResource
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

        # When the person was deactivated there; null while they have access
        def deactivated_at
          @backing_store.get("deactivatedAt")
        end

        def deactivated_at=(value)
          @backing_store.set("deactivatedAt", value)
        end

        # The Membership id, which a Role change names
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # The person's Role there
        def role
          @backing_store.get("role")
        end

        def role=(value)
          @backing_store.set("role", value)
        end

        # A Workspace of the Organization, as a person's place names it
        def workspace
          @backing_store.get("workspace")
        end

        def workspace=(value)
          @backing_store.set("workspace", value)
        end

        # Instantiates a new OrganizationMembershipResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a organization_membership_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          OrganizationMembershipResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "deactivatedAt" => ->(n) { @backing_store.set("deactivatedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "role" => ->(n) { @backing_store.set("role", n.get_enum_value(Sphericon::Generated::Models::OrganizationPersonRole)) },
            "workspace" => ->(n) { @backing_store.set("workspace", n.get_object_value(->(pn) { Sphericon::Generated::Models::OrganizationPersonWorkspace.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("deactivatedAt", @backing_store.get("deactivatedAt"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_enum_value("role", @backing_store.get("role"))
          writer.write_object_value("workspace", @backing_store.get("workspace"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
