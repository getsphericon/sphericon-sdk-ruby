# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Request body for updating a webhook endpoint
      class UpdateWebhookInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # Whether the endpoint receives deliveries. Those queued before it is turned off wait, and go out once it is turned on, the oldest first, unless they are more than 72 hours old. Events that happen while it is off are not sent later.
        def enabled
          @backing_store.get("enabled")
        end

        def enabled=(value)
          @backing_store.set("enabled", value)
        end

        # Event selections. An empty filter receives all ordinary live Workspace Events. Operational Events always require explicit selection.
        def event_types
          @backing_store.get("eventTypes")
        end

        def event_types=(value)
          @backing_store.set("eventTypes", value)
        end

        # The API tokens whose changes the endpoint leaves out, by id: an Event a request with one of them publishes is not sent here, whatever the Event selections. What the app does later in answer, such as an Action of a Rule or a Step of an Automation, and what a background job finishes is sent. What the change does at once is part of it: an Enrollment that an opt-out ends is not sent. The list replaces the current one, and an empty list leaves nothing out. A token added is an API token of this Workspace that is not revoked: not a Personal token, an Agent connection or an Organization token. A revoked one already in the list may stay.
        def excluded_api_token_ids
          @backing_store.get("excludedApiTokenIds")
        end

        def excluded_api_token_ids=(value)
          @backing_store.set("excludedApiTokenIds", value)
        end

        # Destination URL (absolute http or https)
        def url
          @backing_store.get("url")
        end

        def url=(value)
          @backing_store.set("url", value)
        end

        # Instantiates a new UpdateWebhookInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a update_webhook_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UpdateWebhookInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "enabled" => ->(n) { @backing_store.set("enabled", n.get_boolean_value) },
            "eventTypes" => ->(n) { @backing_store.set("eventTypes", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::WebhookEventSelectionInput.create_from_discriminator_value(pn) })) },
            "excludedApiTokenIds" => ->(n) { @backing_store.set("excludedApiTokenIds", n.get_collection_of_primitive_values(String)) },
            "url" => ->(n) { @backing_store.set("url", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_boolean_value("enabled", @backing_store.get("enabled"))
          writer.write_collection_of_object_values("eventTypes", @backing_store.get("eventTypes"))
          writer.write_collection_of_primitive_values("excludedApiTokenIds", @backing_store.get("excludedApiTokenIds"))
          writer.write_string_value("url", @backing_store.get("url"))
        end
      end
    end
  end
end
