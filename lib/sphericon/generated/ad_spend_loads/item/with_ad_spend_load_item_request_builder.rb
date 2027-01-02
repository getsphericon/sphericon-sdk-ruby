# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "./undo/undo_request_builder"

module Sphericon
  module Generated
    module AdSpendLoads
      module Item
        # Builds and executes requests for operations under #ad-spend-loads#{adSpendLoadId}
        class WithAdSpendLoadItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
          # The undo property
          def undo
            Sphericon::Generated::AdSpendLoads::Item::Undo::UndoRequestBuilder.new(@path_parameters, @request_adapter)
          end

          # Instantiates a new WithAdSpendLoadItemRequestBuilder and sets the default values.
          # @param path_parameters Path parameters for the request
          # @param request_adapter The request adapter to use to execute the requests.
          # @return a void
          def initialize(path_parameters, request_adapter)
            super(path_parameters, request_adapter, "{+baseurl}/ad-spend-loads/{adSpendLoadId}")
          end
        end
      end
    end
  end
end
