# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Composed type wrapper for classes AutomationWorkspaceResultCountingMember1, float
      class AutomationWorkspaceResultCounting
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # Composed type representation for type AutomationWorkspaceResultCountingMember1
        def automation_workspace_result_counting_member1
          @backing_store.get("AutomationWorkspaceResult_countingMember1")
        end

        def automation_workspace_result_counting_member1=(value)
          @backing_store.set("AutomationWorkspaceResult_countingMember1", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # Composed type representation for type float
        def float
          @backing_store.get("float")
        end

        def float=(value)
          @backing_store.set("float", value)
        end

        # Instantiates a new AutomationWorkspaceResultCounting and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a automation_workspace_result_counting
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          result = AutomationWorkspaceResultCounting.new
          val_float = parse_node.get_float_value
          if !val_float.nil?
            result.float = val_float
          else
            result.automation_workspace_result_counting_member1 = Sphericon::Generated::Models::AutomationWorkspaceResultCountingMember1.new
          end
          result
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          return MicrosoftKiotaAbstractions::ParseNodeHelper.merge_deserializers_for_intersection_wrapper(@backing_store.get("AutomationWorkspaceResult_countingMember1")) if @backing_store.get("AutomationWorkspaceResult_countingMember1")

          {}
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          if !@backing_store.get("float").nil?
            writer.write_float_value(nil, @backing_store.get("float"))
          else
            composed_values = [@backing_store.get("AutomationWorkspaceResult_countingMember1")].compact
            writer.write_object_value(nil, *composed_values) unless composed_values.empty?
          end
        end
      end
    end
  end
end
