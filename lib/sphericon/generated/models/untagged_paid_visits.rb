# frozen_string_literal: true

require "date"
require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Paid visits of one tagging that came without a `utm_id`
      class UntaggedPaidVisits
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

        # `utm_campaign`, empty when the address had none
        def campaign
          @backing_store.get("campaign")
        end

        def campaign=(value)
          @backing_store.set("campaign", value)
        end

        # `gclid`, `msclkid` or `ttclid` when the ad's platform added that click ID, else empty
        def click_id
          @backing_store.get("clickId")
        end

        def click_id=(value)
          @backing_store.set("clickId", value)
        end

        # The lastAt property
        def last_at
          @backing_store.get("lastAt")
        end

        def last_at=(value)
          @backing_store.set("lastAt", value)
        end

        # `utm_medium`, empty when the address had none
        def medium
          @backing_store.get("medium")
        end

        def medium=(value)
          @backing_store.set("medium", value)
        end

        # `utm_source`, empty when the address had none
        def source
          @backing_store.get("source")
        end

        def source=(value)
          @backing_store.set("source", value)
        end

        # The visits property
        def visits
          @backing_store.get("visits")
        end

        def visits=(value)
          @backing_store.set("visits", value)
        end

        # Instantiates a new UntaggedPaidVisits and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a untagged_paid_visits
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UntaggedPaidVisits.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "campaign" => ->(n) { @backing_store.set("campaign", n.get_string_value) },
            "clickId" => ->(n) { @backing_store.set("clickId", n.get_string_value) },
            "lastAt" => ->(n) { @backing_store.set("lastAt", n.get_date_time_value) },
            "medium" => ->(n) { @backing_store.set("medium", n.get_string_value) },
            "source" => ->(n) { @backing_store.set("source", n.get_string_value) },
            "visits" => ->(n) { @backing_store.set("visits", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_string_value("campaign", @backing_store.get("campaign"))
          writer.write_string_value("clickId", @backing_store.get("clickId"))
          writer.write_date_time_value("lastAt", @backing_store.get("lastAt"))
          writer.write_string_value("medium", @backing_store.get("medium"))
          writer.write_string_value("source", @backing_store.get("source"))
          writer.write_number_value("visits", @backing_store.get("visits"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
