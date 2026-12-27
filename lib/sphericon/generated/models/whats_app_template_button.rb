# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One button of a template
      class WhatsAppTemplateButton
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

        # Whether `{{ unsubscribe_url }}` in the suffix would make a broken link, which Schedule and Publish refuse: the button's URL is on the tracking domain and is not the start of the unsubscribe link. With this and `opensUnsubscribeLink` both false the whole link is added to the button's URL
        def breaks_unsubscribe_link
          @backing_store.get("breaksUnsubscribeLink")
        end

        def breaks_unsubscribe_link=(value)
          @backing_store.set("breaksUnsubscribeLink", value)
        end

        # The button's place among the template's buttons, from 0
        def index
          @backing_store.get("index")
        end

        def index=(value)
          @backing_store.set("index", value)
        end

        # What the button does
        def kind
          @backing_store.get("kind")
        end

        def kind=(value)
          @backing_store.set("kind", value)
        end

        # Whether `{{ unsubscribe_url }}` in the suffix opens the unsubscribe page: the button's URL is the start of the unsubscribe link
        def opens_unsubscribe_link
          @backing_store.get("opensUnsubscribeLink")
        end

        def opens_unsubscribe_link=(value)
          @backing_store.set("opensUnsubscribeLink", value)
        end

        # Whether a tap on the button unsubscribes the person: a quick reply whose label is the opt-out of a marketing template. A tap on any other button is an ordinary reply
        def opt_out
          @backing_store.get("optOut")
        end

        def opt_out=(value)
          @backing_store.set("optOut", value)
        end

        # The number of a phone button, else empty
        def phone_number
          @backing_store.get("phoneNumber")
        end

        def phone_number=(value)
          @backing_store.set("phoneNumber", value)
        end

        # The button's label
        def text
          @backing_store.get("text")
        end

        def text=(value)
          @backing_store.set("text", value)
        end

        # Whether a full link mapped to the suffix is tracked: the button's URL starts with the Workspace's Tracking domain
        def tracks_suffix
          @backing_store.get("tracksSuffix")
        end

        def tracks_suffix=(value)
          @backing_store.set("tracksSuffix", value)
        end

        # The URL of a URL button, else empty
        def url
          @backing_store.get("url")
        end

        def url=(value)
          @backing_store.set("url", value)
        end

        # The URL's variable, whose value is the button's suffix
        def variables
          @backing_store.get("variables")
        end

        def variables=(value)
          @backing_store.set("variables", value)
        end

        # Instantiates a new WhatsAppTemplateButton and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a whats_app_template_button
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          WhatsAppTemplateButton.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "breaksUnsubscribeLink" => ->(n) { @backing_store.set("breaksUnsubscribeLink", n.get_boolean_value) },
            "index" => ->(n) { @backing_store.set("index", n.get_number_value) },
            "kind" => ->(n) { @backing_store.set("kind", n.get_enum_value(Sphericon::Generated::Models::WhatsAppButtonKind)) },
            "opensUnsubscribeLink" => ->(n) { @backing_store.set("opensUnsubscribeLink", n.get_boolean_value) },
            "optOut" => ->(n) { @backing_store.set("optOut", n.get_boolean_value) },
            "phoneNumber" => ->(n) { @backing_store.set("phoneNumber", n.get_string_value) },
            "text" => ->(n) { @backing_store.set("text", n.get_string_value) },
            "tracksSuffix" => ->(n) { @backing_store.set("tracksSuffix", n.get_boolean_value) },
            "url" => ->(n) { @backing_store.set("url", n.get_string_value) },
            "variables" => ->(n) { @backing_store.set("variables", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::WhatsAppTemplateVariable.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_boolean_value("breaksUnsubscribeLink", @backing_store.get("breaksUnsubscribeLink"))
          writer.write_number_value("index", @backing_store.get("index"))
          writer.write_enum_value("kind", @backing_store.get("kind"))
          writer.write_boolean_value("opensUnsubscribeLink", @backing_store.get("opensUnsubscribeLink"))
          writer.write_boolean_value("optOut", @backing_store.get("optOut"))
          writer.write_string_value("phoneNumber", @backing_store.get("phoneNumber"))
          writer.write_string_value("text", @backing_store.get("text"))
          writer.write_boolean_value("tracksSuffix", @backing_store.get("tracksSuffix"))
          writer.write_string_value("url", @backing_store.get("url"))
          writer.write_collection_of_object_values("variables", @backing_store.get("variables"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
