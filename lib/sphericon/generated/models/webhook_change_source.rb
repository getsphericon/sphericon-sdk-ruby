# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What made the change a delivery tells of: whose request, page or message published the event. An event published later in answer to a change, by a Rule, an Automation or a background job, says `system` and not the source of the change it answers. A User or a staff member is never identified here.
      class WebhookChangeSource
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

        # The API token of an `api_token` change, by its id: a receiver that writes with the token knows its own changes by it. Null for every other kind
        def api_token_id
          @backing_store.get("apiTokenId")
        end

        def api_token_id=(value)
          @backing_store.set("apiTokenId", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The kind, an open enum (ADR 0345): `WebhookChangeSourceKind` lists the kinds known today, and a later release may add one, so a receiver accepts a string it does not know. `contact`: the person themselves, known or not, by a page, a link, a form or a message to a bot. `user`: a User signed in to the app. `api_token`: a request with an API token of the Workspace. `organization_token`: a request with an Organization token. `personal_token`: a request with a Personal token. `agent_connection`: a request through an Agent connection. `staff`: the platform's own staff. `system`: the app (a Rule, an Automation, a background job), or a provider or another connected service that reported it.
        def kind
          @backing_store.get("kind")
        end

        def kind=(value)
          @backing_store.set("kind", value)
        end

        # Instantiates a new WebhookChangeSource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a webhook_change_source
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WebhookChangeSource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "apiTokenId" => ->(n) { @backing_store.set("apiTokenId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "kind" => ->(n) { @backing_store.set("kind", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("apiTokenId", @backing_store.get("apiTokenId"))
          writer.write_string_value("kind", @backing_store.get("kind"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
