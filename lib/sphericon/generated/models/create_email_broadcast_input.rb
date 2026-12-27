# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Request body for creating an email broadcast: an omitted field takes its default
      class CreateEmailBroadcastInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # Sender email address: it must be on a verified Sending domain of the workspace, or the create is a 400. Null or omitted means the integration's default.
        def from_email
          @backing_store.get("fromEmail")
        end

        def from_email=(value)
          @backing_store.set("fromEmail", value)
        end

        # Sending integration, of the broadcast's Channel; null or omitted means the Channel's default. An archived integration, or one of another Channel, is refused with 400.
        def integration_id
          @backing_store.get("integrationId")
        end

        def integration_id=(value)
          @backing_store.set("integrationId", value)
        end

        # Internal broadcast name
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The segment the broadcast goes to; all contacts is a segment whose condition is empty. Omitted leaves the audience to be chosen later (ADR 0202): Send and Schedule refuse the draft with 400 until an update or a change of its segment names one. An archived segment is refused with 400.
        def segment_id
          @backing_store.get("segmentId")
        end

        def segment_id=(value)
          @backing_store.set("segmentId", value)
        end

        # The topic the broadcast belongs to (ADR 0276): an opt-out of it stops the broadcast's email, and its unsubscribe link leaves the topic. Null or omitted is none. An unknown or archived topic is refused with 400.
        def topic_id
          @backing_store.get("topicId")
        end

        def topic_id=(value)
          @backing_store.set("topicId", value)
        end

        # What the broadcast says, one Variant for now; omitted is an empty subject and body from the integration's default sender
        def variants
          @backing_store.get("variants")
        end

        def variants=(value)
          @backing_store.set("variants", value)
        end

        # Instantiates a new CreateEmailBroadcastInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a create_email_broadcast_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CreateEmailBroadcastInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "fromEmail" => ->(n) { @backing_store.set("fromEmail", n.get_object_value(->(pn) { Sphericon::Generated::Models::EmailAddress.create_from_discriminator_value(pn) })) },
            "integrationId" => ->(n) { @backing_store.set("integrationId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "segmentId" => ->(n) { @backing_store.set("segmentId", n.get_string_value) },
            "topicId" => ->(n) { @backing_store.set("topicId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "variants" => ->(n) { @backing_store.set("variants", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::EmailBroadcastVariantInput.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("fromEmail", @backing_store.get("fromEmail"))
          writer.write_object_value("integrationId", @backing_store.get("integrationId"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_string_value("segmentId", @backing_store.get("segmentId"))
          writer.write_object_value("topicId", @backing_store.get("topicId"))
          writer.write_collection_of_object_values("variants", @backing_store.get("variants"))
        end
      end
    end
  end
end
