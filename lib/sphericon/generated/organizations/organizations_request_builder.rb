# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "./item/with_organization_item_request_builder"

module Sphericon
  module Generated
    module Organizations
      # Builds and executes requests for operations under #organizations
      class OrganizationsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
        # Gets an item from the Sphericon::Generated.organizations.item collection
        # @param organization_id The id of the Organization the token belongs to
        # @return a with_organization_item_request_builder
        def by_organization_id(organization_id)
          raise StandardError, "organization_id cannot be null" if organization_id.nil?

          url_tpl_params = @path_parameters.clone
          url_tpl_params["organizationId"] = organization_id
          Sphericon::Generated::Organizations::Item::WithOrganizationItemRequestBuilder.new(url_tpl_params, @request_adapter)
        end

        # Instantiates a new OrganizationsRequestBuilder and sets the default values.
        # @param path_parameters Path parameters for the request
        # @param request_adapter The request adapter to use to execute the requests.
        # @return a void
        def initialize(path_parameters, request_adapter)
          super(path_parameters, request_adapter, "{+baseurl}/organizations")
        end
      end
    end
  end
end
