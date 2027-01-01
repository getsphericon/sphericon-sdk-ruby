# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # An amount of money in its currency
      class CampaignAmount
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

        # An exact amount of money: a decimal in the main unit of its currency, with all the places ISO 4217gives that currency, such as `1234.00` for USD and `1234` for JPY. It is a string, so no parserreads it as a binary float; the currency is in the same response. Negative when refunds outweighsales.
        def amount
          @backing_store.get("amount")
        end

        def amount=(value)
          @backing_store.set("amount", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # An ISO 4217 alphabetic currency code in capitals, such as `EUR`. Which codes exist is decidedby the server, which refuses an unknown one with a reason.
        def currency
          @backing_store.get("currency")
        end

        def currency=(value)
          @backing_store.set("currency", value)
        end

        # Instantiates a new CampaignAmount and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a campaign_amount
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CampaignAmount.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "amount" => ->(n) { @backing_store.set("amount", n.get_string_value) },
            "currency" => ->(n) { @backing_store.set("currency", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("amount", @backing_store.get("amount"))
          writer.write_string_value("currency", @backing_store.get("currency"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
