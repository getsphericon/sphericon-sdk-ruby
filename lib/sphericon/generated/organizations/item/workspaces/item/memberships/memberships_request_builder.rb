# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "./item/with_membership_item_request_builder"

module Sphericon
  module Generated
    module Organizations
      module Item
        module Workspaces
          module Item
            module Memberships
              # Builds and executes requests for operations under #organizations#{organizationId}#workspaces#{workspaceId}#memberships
              class MembershipsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
                # Gets an item from the Sphericon::Generated.organizations.item.workspaces.item.memberships.item collection
                # @param membership_id The id of the Membership
                # @return a with_membership_item_request_builder
                def by_membership_id(membership_id)
                  raise StandardError, "membership_id cannot be null" if membership_id.nil?

                  url_tpl_params = @path_parameters.clone
                  url_tpl_params["membershipId"] = membership_id
                  Sphericon::Generated::Organizations::Item::Workspaces::Item::Memberships::Item::WithMembershipItemRequestBuilder.new(url_tpl_params, @request_adapter)
                end

                # Instantiates a new MembershipsRequestBuilder and sets the default values.
                # @param path_parameters Path parameters for the request
                # @param request_adapter The request adapter to use to execute the requests.
                # @return a void
                def initialize(path_parameters, request_adapter)
                  super(path_parameters, request_adapter, "{+baseurl}/organizations/{organizationId}/workspaces/{workspaceId}/memberships")
                end
              end
            end
          end
        end
      end
    end
  end
end
