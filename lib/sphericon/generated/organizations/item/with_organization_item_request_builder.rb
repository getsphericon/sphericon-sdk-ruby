# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "./invitations/invitations_request_builder"
require_relative "./people/people_request_builder"
require_relative "./workspaces/workspaces_request_builder"

module Sphericon
  module Generated
    module Organizations
      module Item
        # Builds and executes requests for operations under #organizations#{organizationId}
        class WithOrganizationItemRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
          # The invitations property
          def invitations
            Sphericon::Generated::Organizations::Item::Invitations::InvitationsRequestBuilder.new(@path_parameters, @request_adapter)
          end

          # The people property
          def people
            Sphericon::Generated::Organizations::Item::People::PeopleRequestBuilder.new(@path_parameters, @request_adapter)
          end

          # The workspaces property
          def workspaces
            Sphericon::Generated::Organizations::Item::Workspaces::WorkspacesRequestBuilder.new(@path_parameters, @request_adapter)
          end

          # Instantiates a new WithOrganizationItemRequestBuilder and sets the default values.
          # @param path_parameters Path parameters for the request
          # @param request_adapter The request adapter to use to execute the requests.
          # @return a void
          def initialize(path_parameters, request_adapter)
            super(path_parameters, request_adapter, "{+baseurl}/organizations/{organizationId}")
          end
        end
      end
    end
  end
end
