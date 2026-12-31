# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The Variant of a Telegram Broadcast as an update writes it: an omitted field keeps its value
      class UpdateTelegramBroadcastVariantInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # Up to 8 link buttons under the message, one per row, in order. An empty list removes them.
        def buttons
          @backing_store.get("buttons")
        end

        def buttons=(value)
          @backing_store.set("buttons", value)
        end

        # The Channel the content is for: the Broadcast's own, which an update cannot change
        def channel
          @backing_store.get("channel")
        end

        def channel=(value)
          @backing_store.set("channel", value)
        end

        # The id of the Variant to write; omitted is the Variant at its place in the list when no Variant names an id, else a new one. An id the Broadcast has no Variant of is refused with 400.
        def id
          @backing_store.get("id")
        end

        def id=(value)
          @backing_store.set("id", value)
        end

        # An https image sent with the message; the text becomes its caption, of at most 1024 characters as written. An empty string removes the image.
        def image_url
          @backing_store.get("imageUrl")
        end

        def image_url=(value)
          @backing_store.set("imageUrl", value)
        end

        # Whether a link in the text unfolds a preview. On when omitted; no effect with an image.
        def link_preview
          @backing_store.get("linkPreview")
        end

        def link_preview=(value)
          @backing_store.set("linkPreview", value)
        end

        # The message text in Telegram's HTML subset (b, i, u, s, a, code, pre, tg-spoiler, blockquote) with Liquid merge tags, at most 4096 characters as written (Schedule refuses a longer one). Nothing is appended to it.
        def text
          @backing_store.get("text")
        end

        def text=(value)
          @backing_store.set("text", value)
        end

        # The label of an unsubscribe button under the message, up to 64 characters. Pressing it is the person's Channel-wide Telegram opt-out. An empty string removes the button.
        def unsubscribe_button
          @backing_store.get("unsubscribeButton")
        end

        def unsubscribe_button=(value)
          @backing_store.set("unsubscribeButton", value)
        end

        # Instantiates a new UpdateTelegramBroadcastVariantInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a update_telegram_broadcast_variant_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UpdateTelegramBroadcastVariantInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "buttons" => ->(n) { @backing_store.set("buttons", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::TelegramButtonInput.create_from_discriminator_value(pn) })) },
            "channel" => ->(n) { @backing_store.set("channel", n.get_enum_value(Sphericon::Generated::Models::UpdateTelegramBroadcastVariantInputChannel)) },
            "id" => ->(n) { @backing_store.set("id", n.get_string_value) },
            "imageUrl" => ->(n) { @backing_store.set("imageUrl", n.get_string_value) },
            "linkPreview" => ->(n) { @backing_store.set("linkPreview", n.get_boolean_value) },
            "text" => ->(n) { @backing_store.set("text", n.get_string_value) },
            "unsubscribeButton" => ->(n) { @backing_store.set("unsubscribeButton", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("buttons", @backing_store.get("buttons"))
          writer.write_enum_value("channel", @backing_store.get("channel"))
          writer.write_string_value("id", @backing_store.get("id"))
          writer.write_string_value("imageUrl", @backing_store.get("imageUrl"))
          writer.write_boolean_value("linkPreview", @backing_store.get("linkPreview"))
          writer.write_string_value("text", @backing_store.get("text"))
          writer.write_string_value("unsubscribeButton", @backing_store.get("unsubscribeButton"))
        end
      end
    end
  end
end
