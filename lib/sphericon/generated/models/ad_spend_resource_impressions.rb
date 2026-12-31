# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Composed type wrapper for classes AdSpendResourceImpressionsMember1, number
      class AdSpendResourceImpressions
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Composed type representation for type AdSpendResourceImpressionsMember1
        def ad_spend_resource_impressions_member1
          @backing_store.get("AdSpendResource_impressionsMember1")
        end

        def ad_spend_resource_impressions_member1=(value)
          @backing_store.set("AdSpendResource_impressionsMember1", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # Composed type representation for type number
        def int64
          @backing_store.get("int64")
        end

        def int64=(value)
          @backing_store.set("int64", value)
        end

        # Instantiates a new AdSpendResourceImpressions and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_resource_impressions
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          result = AdSpendResourceImpressions.new
          val_int64 = parse_node.get_number_value
          if !val_int64.nil?
            result.int64 = val_int64
          else
            result.ad_spend_resource_impressions_member1 = Sphericon::Generated::Models::AdSpendResourceImpressionsMember1.new
          end
          result
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@backing_store.get("AdSpendResource_impressionsMember1")) if @backing_store.get("AdSpendResource_impressionsMember1")

          {}
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          if !@backing_store.get("int64").nil?
            writer.write_number_value(nil, @backing_store.get("int64"))
          else
            composed_values = [@backing_store.get("AdSpendResource_impressionsMember1")].compact
            writer.write_object_value(nil, *composed_values) unless composed_values.empty?
          end
        end
      end
    end
  end
end
