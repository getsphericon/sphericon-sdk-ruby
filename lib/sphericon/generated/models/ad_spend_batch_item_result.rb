# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Per-row result of an ad spend batch, in request order
      class AdSpendBatchItemResult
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

        # Why a `failed` row was refused, shaped like the problem the row alone would have been answeredwith: its `code`, `status`, `detail` and `errors`, whose pointers are into the request(`/rows/1/spend`). Null when the row is kept
        def error
          @backing_store.get("error")
        end

        def error=(value)
          @backing_store.set("error", value)
        end

        # Zero-based position of the row in the request
        def index
          @backing_store.get("index")
        end

        def index=(value)
          @backing_store.set("index", value)
        end

        # saved when the row is kept, new or in place of the one before; failed when it was refused
        def status
          @backing_store.get("status")
        end

        def status=(value)
          @backing_store.set("status", value)
        end

        # Instantiates a new AdSpendBatchItemResult and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a ad_spend_batch_item_result
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          AdSpendBatchItemResult.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "error" => ->(n) { @backing_store.set("error", n.get_object_value(->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) })) },
            "index" => ->(n) { @backing_store.set("index", n.get_number_value) },
            "status" => ->(n) { @backing_store.set("status", n.get_enum_value(Sphericon::Generated::Models::AdSpendBatchStatus)) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("error", @backing_store.get("error"))
          writer.write_number_value("index", @backing_store.get("index"))
          writer.write_enum_value("status", @backing_store.get("status"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
