# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The suffix of one URL button, as stored
      class StoredWhatsAppButtonValue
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

        # The button's place among the template's buttons, from 0
        def index
          @backing_store.get("index")
        end

        def index=(value)
          @backing_store.set("index", value)
        end

        # The name of the URL's variable, empty for a numbered one
        def parameter_name
          @backing_store.get("parameterName")
        end

        def parameter_name=(value)
          @backing_store.set("parameterName", value)
        end

        # A Liquid expression appended to the button's URL. A full link here is tracked, and goes out as a short link, when the button's `tracksSuffix` is set
        def suffix
          @backing_store.get("suffix")
        end

        def suffix=(value)
          @backing_store.set("suffix", value)
        end

        # The button's URL as the template list gives it, with its variable
        def url
          @backing_store.get("url")
        end

        def url=(value)
          @backing_store.set("url", value)
        end

        # Instantiates a new StoredWhatsAppButtonValue and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a stored_whats_app_button_value
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          StoredWhatsAppButtonValue.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "index" => ->(n) { @backing_store.set("index", n.get_number_value) },
            "parameterName" => ->(n) { @backing_store.set("parameterName", n.get_string_value) },
            "suffix" => ->(n) { @backing_store.set("suffix", n.get_string_value) },
            "url" => ->(n) { @backing_store.set("url", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_number_value("index", @backing_store.get("index"))
          writer.write_string_value("parameterName", @backing_store.get("parameterName"))
          writer.write_string_value("suffix", @backing_store.get("suffix"))
          writer.write_string_value("url", @backing_store.get("url"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
