# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Request body for updating a draft email broadcast
      class UpdateEmailBroadcastInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # Sender email address: a new value must be on a verified Sending domain of the workspace, or the write is a 400. An unchanged one is not re-checked, so a draft whose domain lost verification stays editable. Null goes back to the integration's default, omitted keeps it.
        def from_email
          @backing_store.get("fromEmail")
        end

        def from_email=(value)
          @backing_store.set("fromEmail", value)
        end

        # Sending integration, of the broadcast's Channel; null means the Channel's default. A change to an archived integration, or to one of another Channel, is refused with 400; the stored one written again is kept.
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

        # The segment the broadcast goes to. A change to an archived segment is refused with 400; the stored one written again is kept, archived or not.
        def segment_id
          @backing_store.get("segmentId")
        end

        def segment_id=(value)
          @backing_store.set("segmentId", value)
        end

        # Test hours; default 4, 24 on revenue
        def test_duration
          @backing_store.get("testDuration")
        end

        def test_duration=(value)
          @backing_store.set("testDuration", value)
        end

        # Test share %, default 20
        def test_share
          @backing_store.get("testShare")
        end

        def test_share=(value)
          @backing_store.set("testShare", value)
        end

        # The topic the broadcast belongs to (ADR 0276), chosen while it is a draft; null removes it, omitted keeps it. An unknown or archived topic is refused with 400; the stored one written again is kept.
        def topic_id
          @backing_store.get("topicId")
        end

        def topic_id=(value)
          @backing_store.set("topicId", value)
        end

        # Its content: one Variant, or up to 8 to split test; an omitted field of it keeps its value. Omitted keeps the content.
        def variants
          @backing_store.get("variants")
        end

        def variants=(value)
          @backing_store.set("variants", value)
        end

        # Default click_rate
        def winner_metric
          @backing_store.get("winnerMetric")
        end

        def winner_metric=(value)
          @backing_store.set("winnerMetric", value)
        end

        # Instantiates a new UpdateEmailBroadcastInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a update_email_broadcast_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UpdateEmailBroadcastInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "fromEmail" => ->(n) { @backing_store.set("fromEmail", n.get_object_value(->(pn) { Sphericon::Generated::Models::EmailAddress.create_from_discriminator_value(pn) })) },
            "integrationId" => ->(n) { @backing_store.set("integrationId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "segmentId" => ->(n) { @backing_store.set("segmentId", n.get_string_value) },
            "testDuration" => ->(n) { @backing_store.set("testDuration", n.get_object_value(->(pn) { Sphericon::Generated::Models::SplitTestHours.create_from_discriminator_value(pn) })) },
            "testShare" => ->(n) { @backing_store.set("testShare", n.get_object_value(->(pn) { Sphericon::Generated::Models::SplitTestShare.create_from_discriminator_value(pn) })) },
            "topicId" => ->(n) { @backing_store.set("topicId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "variants" => ->(n) { @backing_store.set("variants", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::UpdateEmailBroadcastVariantInput.create_from_discriminator_value(pn) })) },
            "winnerMetric" => ->(n) { @backing_store.set("winnerMetric", n.get_enum_value(Sphericon::Generated::Models::WinnerMetric)) }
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
          writer.write_object_value("testDuration", @backing_store.get("testDuration"))
          writer.write_object_value("testShare", @backing_store.get("testShare"))
          writer.write_object_value("topicId", @backing_store.get("topicId"))
          writer.write_collection_of_object_values("variants", @backing_store.get("variants"))
          writer.write_enum_value("winnerMetric", @backing_store.get("winnerMetric"))
        end
      end
    end
  end
end
