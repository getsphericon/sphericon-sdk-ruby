# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # An email broadcast
      class EmailBroadcastResource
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

        # When the broadcast was archived; null while it is kept. An archived broadcast is read-only until it is unarchived.
        def archived_at
          @backing_store.get("archivedAt")
        end

        def archived_at=(value)
          @backing_store.set("archivedAt", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The Channel the broadcast sends on, fixed when it was created
        def channel
          @backing_store.get("channel")
        end

        def channel=(value)
          @backing_store.set("channel", value)
        end

        # Creation timestamp
        def created_at
          @backing_store.get("createdAt")
        end

        def created_at=(value)
          @backing_store.set("createdAt", value)
        end

        # When the broadcast failed
        def failed_at
          @backing_store.get("failedAt")
        end

        def failed_at=(value)
          @backing_store.set("failedAt", value)
        end

        # Sender email address; null is the integration's default
        def from_email
          @backing_store.get("fromEmail")
        end

        def from_email=(value)
          @backing_store.set("fromEmail", value)
        end

        # Unique identifier
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # Internal broadcast name
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # The revision of the state this answer shows (ADR 0119): an update, a change of its segment and Schedule name it
        def revision
          @backing_store.get("revision")
        end

        def revision=(value)
          @backing_store.set("revision", value)
        end

        # When the broadcast is scheduled to send, or null while it is not scheduled
        def schedule
          @backing_store.get("schedule")
        end

        def schedule=(value)
          @backing_store.set("schedule", value)
        end

        # Segment this broadcast goes to; null while its audience is not chosen, which Schedule refuses (ADR 0149). All contacts is a segment whose condition is empty. Once the broadcast leaves draft it pins the segment's latest version (`segmentVersion`), which its recipients are resolved from.
        def segment_id
          @backing_store.get("segmentId")
        end

        def segment_id=(value)
          @backing_store.set("segmentId", value)
        end

        # The version of its segment the broadcast pinned when it was last scheduled or sent (ADR 0316): its recipients are resolved from that version's condition, so a later edit of the segment changes nothing for it. Null on a draft, which follows the segment's latest version; Unschedule and Cancel to draft drop the pin, and Schedule again, on a scheduled broadcast too, pins the then latest one
        def segment_version
          @backing_store.get("segmentVersion")
        end

        def segment_version=(value)
          @backing_store.set("segmentVersion", value)
        end

        # Where the broadcast is in its sending. Broadcasts created here are always drafts.
        def send_state
          @backing_store.get("sendState")
        end

        def send_state=(value)
          @backing_store.set("sendState", value)
        end

        # When the broadcast finished sending
        def sent_at
          @backing_store.get("sentAt")
        end

        def sent_at=(value)
          @backing_store.set("sentAt", value)
        end

        # How many hours the test window stays open; null for a broadcast that was never a Split test
        def test_duration
          @backing_store.get("testDuration")
        end

        def test_duration=(value)
          @backing_store.set("testDuration", value)
        end

        # When the Split test's window ends: the test duration after the last message of the test share went out. Null until it did, and for a broadcast that is no Split test
        def test_ends_at
          @backing_store.get("testEndsAt")
        end

        def test_ends_at=(value)
          @backing_store.set("testEndsAt", value)
        end

        # The percent of the audience that receives the test share; null for a broadcast that was never a Split test
        def test_share
          @backing_store.get("testShare")
        end

        def test_share=(value)
          @backing_store.set("testShare", value)
        end

        # The topic the broadcast belongs to (ADR 0276); null for none. An opt-out of it stops the broadcast's email with an opt-out of all broadcasts, and the broadcast's unsubscribe link leaves the topic. It is chosen while the broadcast is a draft and fixed with its content.
        def topic_id
          @backing_store.get("topicId")
        end

        def topic_id=(value)
          @backing_store.set("topicId", value)
        end

        # Last update timestamp
        def updated_at
          @backing_store.get("updatedAt")
        end

        def updated_at=(value)
          @backing_store.set("updatedAt", value)
        end

        # What the broadcast says: its Variants, each in the shape of its Channel (ADR 0152). One, or up to 8 for a Split test.
        def variants
          @backing_store.get("variants")
        end

        def variants=(value)
          @backing_store.set("variants", value)
        end

        # What the Split test's Winner is picked by; null for a broadcast that was never a Split test
        def winner_metric
          @backing_store.get("winnerMetric")
        end

        def winner_metric=(value)
          @backing_store.set("winnerMetric", value)
        end

        # The Variant picked as the Winner of the Split test; null while none is
        def winner_variant_id
          @backing_store.get("winnerVariantId")
        end

        def winner_variant_id=(value)
          @backing_store.set("winnerVariantId", value)
        end

        # How it was picked, read once; null while no Winner is
        def winner_verdict
          @backing_store.get("winnerVerdict")
        end

        def winner_verdict=(value)
          @backing_store.set("winnerVerdict", value)
        end

        # Instantiates a new EmailBroadcastResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a email_broadcast_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          EmailBroadcastResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "archivedAt" => ->(n) { @backing_store.set("archivedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "channel" => ->(n) { @backing_store.set("channel", n.get_enum_value(Sphericon::Generated::Models::EmailBroadcastResourceChannel)) },
            "createdAt" => ->(n) { @backing_store.set("createdAt", n.get_date_time_value) },
            "failedAt" => ->(n) { @backing_store.set("failedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "fromEmail" => ->(n) { @backing_store.set("fromEmail", n.get_object_value(->(pn) { Sphericon::Generated::Models::EmailAddress.create_from_discriminator_value(pn) })) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "revision" => ->(n) { @backing_store.set("revision", n.get_number_value) },
            "schedule" => ->(n) { @backing_store.set("schedule", n.get_object_value(->(pn) { Sphericon::Generated::Models::BroadcastSchedule.create_from_discriminator_value(pn) })) },
            "segmentId" => ->(n) { @backing_store.set("segmentId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "segmentVersion" => ->(n) { @backing_store.set("segmentVersion", n.get_object_value(->(pn) { Sphericon::Generated::Models::VersionNumber.create_from_discriminator_value(pn) })) },
            "sendState" => ->(n) { @backing_store.set("sendState", n.get_enum_value(Sphericon::Generated::Models::BroadcastSendState)) },
            "sentAt" => ->(n) { @backing_store.set("sentAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "testDuration" => ->(n) { @backing_store.set("testDuration", n.get_object_value(->(pn) { Sphericon::Generated::Models::EmailBroadcastResourceTestDuration.create_from_discriminator_value(pn) })) },
            "testEndsAt" => ->(n) { @backing_store.set("testEndsAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "testShare" => ->(n) { @backing_store.set("testShare", n.get_object_value(->(pn) { Sphericon::Generated::Models::EmailBroadcastResourceTestShare.create_from_discriminator_value(pn) })) },
            "topicId" => ->(n) { @backing_store.set("topicId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "updatedAt" => ->(n) { @backing_store.set("updatedAt", n.get_date_time_value) },
            "variants" => ->(n) { @backing_store.set("variants", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::EmailBroadcastVariant.create_from_discriminator_value(pn) })) },
            "winnerMetric" => ->(n) { @backing_store.set("winnerMetric", n.get_enum_value(Sphericon::Generated::Models::WinnerMetric)) },
            "winnerVariantId" => ->(n) { @backing_store.set("winnerVariantId", n.get_object_value(->(pn) { Sphericon::Generated::Models::EntityId.create_from_discriminator_value(pn) })) },
            "winnerVerdict" => ->(n) { @backing_store.set("winnerVerdict", n.get_enum_value(Sphericon::Generated::Models::WinnerVerdict)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("archivedAt", @backing_store.get("archivedAt"))
          writer.write_enum_value("channel", @backing_store.get("channel"))
          writer.write_date_time_value("createdAt", @backing_store.get("createdAt"))
          writer.write_object_value("failedAt", @backing_store.get("failedAt"))
          writer.write_object_value("fromEmail", @backing_store.get("fromEmail"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_number_value("revision", @backing_store.get("revision"))
          writer.write_object_value("schedule", @backing_store.get("schedule"))
          writer.write_object_value("segmentId", @backing_store.get("segmentId"))
          writer.write_object_value("segmentVersion", @backing_store.get("segmentVersion"))
          writer.write_enum_value("sendState", @backing_store.get("sendState"))
          writer.write_object_value("sentAt", @backing_store.get("sentAt"))
          writer.write_object_value("testDuration", @backing_store.get("testDuration"))
          writer.write_object_value("testEndsAt", @backing_store.get("testEndsAt"))
          writer.write_object_value("testShare", @backing_store.get("testShare"))
          writer.write_object_value("topicId", @backing_store.get("topicId"))
          writer.write_date_time_value("updatedAt", @backing_store.get("updatedAt"))
          writer.write_collection_of_object_values("variants", @backing_store.get("variants"))
          writer.write_enum_value("winnerMetric", @backing_store.get("winnerMetric"))
          writer.write_object_value("winnerVariantId", @backing_store.get("winnerVariantId"))
          writer.write_enum_value("winnerVerdict", @backing_store.get("winnerVerdict"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
