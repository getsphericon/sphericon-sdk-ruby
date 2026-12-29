# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "./deactivate/deactivate_request_builder"

module Sphericon
  module Generated
    module Organizations
      module Item
        module People
          module Item
            # Builds and executes requests for operations under #organizations#{organizationId}#people#{userId}
            class WithUserItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
              # The deactivate property
              def deactivate
                Sphericon::Generated::Organizations::Item::People::Item::Deactivate::DeactivateRequestBuilder.new(@path_parameters, @request_adapter)
              end

              # Instantiates a new WithUserItemRequestBuilder and sets the default values.
              # @param path_parameters Path parameters for the request
              # @param request_adapter The request adapter to use to execute the requests.
              # @return a void
              def initialize(path_parameters, request_adapter)
                super(path_parameters, request_adapter, "{+baseurl}/organizations/{organizationId}/people/{userId}")
              end
            end
          end
        end
      end
    end
  end
end
