# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Send a single transactional email by rendering a referenced template.
      class SendTransactionalEmailInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Files sent with the email. They are not kept: the Message does not name them
        def attachments
          @backing_store.get("attachments")
        end

        def attachments=(value)
          @backing_store.set("attachments", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # Addresses that get a copy no other recipient sees, under the rules of `cc`
        def bcc
          @backing_store.get("bcc")
        end

        def bcc=(value)
          @backing_store.set("bcc", value)
        end

        # Addresses that get a copy and that every recipient sees. The Message is the destination'salone and names no copy. A copy to an address in Suppression is left out and the rest goes; asuppressed `destination` sends nothing to anyone. Copies cannot go with `track`, which could nottell who opened the email.
        def cc
          @backing_store.get("cc")
        end

        def cc=(value)
          @backing_store.set("cc", value)
        end

        # The destination email address
        def destination
          @backing_store.get("destination")
        end

        def destination=(value)
          @backing_store.set("destination", value)
        end

        # Where a reply goes; left out, the Sending domain's default Reply-To
        def reply_to
          @backing_store.get("replyTo")
        end

        def reply_to=(value)
          @backing_store.set("replyTo", value)
        end

        # The Template to render at send time (bound by reference, not copied)
        def template_id
          @backing_store.get("templateId")
        end

        def template_id=(value)
          @backing_store.set("templateId", value)
        end

        # Track opens and clicks of this message (default false). The email then carries an openpixel and its links are rewritten; it stays transactional: no unsubscribe link, the sameeligibility and Suppression. Events attach to the Contact the address resolves to, elseare kept by address.
        def track
          @backing_store.get("track")
        end

        def track=(value)
          @backing_store.set("track", value)
        end

        # Per-call variables merged into the template's subject and body (Liquid `{{ }}`)
        def variables
          @backing_store.get("variables")
        end

        def variables=(value)
          @backing_store.set("variables", value)
        end

        # Instantiates a new SendTransactionalEmailInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("track", false)
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a send_transactional_email_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          SendTransactionalEmailInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "attachments" => ->(n) { @backing_store.set("attachments", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::EmailAttachmentInput.create_from_discriminator_value(pn) })) },
            "bcc" => ->(n) { @backing_store.set("bcc", n.get_collection_of_primitive_values(String)) },
            "cc" => ->(n) { @backing_store.set("cc", n.get_collection_of_primitive_values(String)) },
            "destination" => ->(n) { @backing_store.set("destination", n.get_string_value) },
            "replyTo" => ->(n) { @backing_store.set("replyTo", n.get_string_value) },
            "templateId" => ->(n) { @backing_store.set("templateId", n.get_string_value) },
            "track" => ->(n) { @backing_store.set("track", n.get_boolean_value) },
            "variables" => ->(n) { @backing_store.set("variables", n.get_object_value(->(pn) { Sphericon::Generated::Models::JsonObject.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_collection_of_object_values("attachments", @backing_store.get("attachments"))
          writer.write_collection_of_primitive_values("bcc", @backing_store.get("bcc"))
          writer.write_collection_of_primitive_values("cc", @backing_store.get("cc"))
          writer.write_string_value("destination", @backing_store.get("destination"))
          writer.write_string_value("replyTo", @backing_store.get("replyTo"))
          writer.write_string_value("templateId", @backing_store.get("templateId"))
          writer.write_boolean_value("track", @backing_store.get("track"))
          writer.write_object_value("variables", @backing_store.get("variables"))
        end
      end
    end
  end
end
