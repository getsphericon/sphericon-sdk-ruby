# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # How the callbacks a Provider sends only to the account's address reach the app (ADR 0309).
      class AccountCallback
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

        # How the callbacks of an SMS or a WhatsApp sender reach the Integration's hook (ADR 0308).
        def setup
          @backing_store.get("setup")
        end

        def setup=(value)
          @backing_store.set("setup", value)
        end

        # The address to paste into the Provider; present only while `setup` is `manual`.
        def url
          @backing_store.get("url")
        end

        def url=(value)
          @backing_store.set("url", value)
        end

        # The verify token to paste beside it; present only while `setup` is `manual`.
        def verify_token
          @backing_store.get("verifyToken")
        end

        def verify_token=(value)
          @backing_store.set("verifyToken", value)
        end

        # Instantiates a new AccountCallback and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a account_callback
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AccountCallback.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "setup" => ->(n) { @backing_store.set("setup", n.get_enum_value(Sphericon::Generated::Models::CallbackSetup)) },
            "url" => ->(n) { @backing_store.set("url", n.get_string_value) },
            "verifyToken" => ->(n) { @backing_store.set("verifyToken", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_enum_value("setup", @backing_store.get("setup"))
          writer.write_string_value("url", @backing_store.get("url"))
          writer.write_string_value("verifyToken", @backing_store.get("verifyToken"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
