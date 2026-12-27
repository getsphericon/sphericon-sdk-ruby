# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # A file sent with a transactional email
      class EmailAttachmentInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Stores model information.
        attr_accessor :backing_store

        # The file, in base64. The files of one email are at most 2 MiB together, before base64
        def content
          @backing_store.get("content")
        end

        def content=(value)
          @backing_store.set("content", value)
        end

        # The file's media type; left out, it is told from the name's extension
        def content_type
          @backing_store.get("contentType")
        end

        def content_type=(value)
          @backing_store.set("contentType", value)
        end

        # The file's name as the recipient sees it, at most 255 bytes in UTF-8. A type mailbox providers refuse, such as a programor a script (`.exe`, `.js`), is refused (400)
        def filename
          @backing_store.get("filename")
        end

        def filename=(value)
          @backing_store.set("filename", value)
        end

        # Instantiates a new EmailAttachmentInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a email_attachment_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          EmailAttachmentInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "content" => ->(n) { @backing_store.set("content", n.get_string_value) },
            "contentType" => ->(n) { @backing_store.set("contentType", n.get_string_value) },
            "filename" => ->(n) { @backing_store.set("filename", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("content", @backing_store.get("content"))
          writer.write_string_value("contentType", @backing_store.get("contentType"))
          writer.write_string_value("filename", @backing_store.get("filename"))
        end
      end
    end
  end
end
