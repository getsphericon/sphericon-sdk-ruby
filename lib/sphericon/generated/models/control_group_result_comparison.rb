# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # One Result of the Workspace's Results list in a Control group period (ADR 0404)
      class ControlGroupResultComparison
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

        # The share of the Contacts of each side, 0 to 1, with at least one Event of the Result from thestart of the period to its end, by the Event's own time: a Contact counts once, however many ithad. The Events counted are those of the Summary that have a Contact: loaded history and Eventsa later Identify linked are in, an order Event sent by the tracker is not. Read from the Eventswhen the report is, so a new Result has its figures for every period at once.
        def contact_share
          @backing_store.get("contactShare")
        end

        def contact_share=(value)
          @backing_store.set("contactShare", value)
        end

        # Surrounding spaces are trimmed; a name empty then is refused (400)
        def name
          @backing_store.get("name")
        end

        def name=(value)
          @backing_store.set("name", value)
        end

        # An id: a decimal string
        def result_id
          @backing_store.get("resultId")
        end

        def result_id=(value)
          @backing_store.set("resultId", value)
        end

        # Instantiates a new ControlGroupResultComparison and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a control_group_result_comparison
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          ControlGroupResultComparison.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "contactShare" => ->(n) { @backing_store.set("contactShare", n.get_object_value(->(pn) { Sphericon::Generated::Models::ControlGroupComparison.create_from_discriminator_value(pn) })) },
            "name" => ->(n) { @backing_store.set("name", n.get_string_value) },
            "resultId" => ->(n) { @backing_store.set("resultId", n.get_string_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("contactShare", @backing_store.get("contactShare"))
          writer.write_string_value("name", @backing_store.get("name"))
          writer.write_string_value("resultId", @backing_store.get("resultId"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
