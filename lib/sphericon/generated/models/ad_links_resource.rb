# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # The link suffixes of the ad platforms, and whether visits tagged by them arrive
      class AdLinksResource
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

        # When the last visit of the period with a `utm_id` came; null when none did
        def last_tagged_at
          @backing_store.get("lastTaggedAt")
        end

        def last_tagged_at=(value)
          @backing_store.set("lastTaggedAt", value)
        end

        # The links property
        def links
          @backing_store.get("links")
        end

        def links=(value)
          @backing_store.set("links", value)
        end

        # The Report days the arrivals are read over: the last 30
        def period
          @backing_store.get("period")
        end

        def period=(value)
          @backing_store.set("period", value)
        end

        # The largest groups of them, 20 at most
        def untagged
          @backing_store.get("untagged")
        end

        def untagged=(value)
          @backing_store.set("untagged", value)
        end

        # The paid visits of the period that came without a `utm_id`
        def untagged_visits
          @backing_store.get("untaggedVisits")
        end

        def untagged_visits=(value)
          @backing_store.set("untaggedVisits", value)
        end

        # Instantiates a new AdLinksResource and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_links_resource
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdLinksResource.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "lastTaggedAt" => ->(n) { @backing_store.set("lastTaggedAt", n.get_object_value(->(pn) { Sphericon::Generated::Models::Timestamp.create_from_discriminator_value(pn) })) },
            "links" => ->(n) { @backing_store.set("links", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::AdLink.create_from_discriminator_value(pn) })) },
            "period" => ->(n) { @backing_store.set("period", n.get_object_value(->(pn) { Sphericon::Generated::Models::AnalyticsDays.create_from_discriminator_value(pn) })) },
            "untagged" => ->(n) { @backing_store.set("untagged", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::UntaggedPaidVisits.create_from_discriminator_value(pn) })) },
            "untaggedVisits" => ->(n) { @backing_store.set("untaggedVisits", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("lastTaggedAt", @backing_store.get("lastTaggedAt"))
          writer.write_collection_of_object_values("links", @backing_store.get("links"))
          writer.write_object_value("period", @backing_store.get("period"))
          writer.write_collection_of_object_values("untagged", @backing_store.get("untagged"))
          writer.write_number_value("untaggedVisits", @backing_store.get("untaggedVisits"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
