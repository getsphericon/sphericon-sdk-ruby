# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../../../models/models"

module Sphericon
  module Generated
    module Organizations
      module Item
        module Invitations
          # Builds and executes requests for operations under #organizations#{organizationId}#invitations
          class InvitationsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
            # Instantiates a new InvitationsRequestBuilder and sets the default values.
            # @param path_parameters Path parameters for the request
            # @param request_adapter The request adapter to use to execute the requests.
            # @return a void
            def initialize(path_parameters, request_adapter)
              super(path_parameters, request_adapter, "{+baseurl}/organizations/{organizationId}/invitations")
            end

            # Invite addresses into several Workspaces: each gets one email and one link that admits to allof them. A Workspace the address is already a member of is skipped and named. The Invitationswork while this token does. 404 for a Workspace that is not the Organization's; 409 for one thatis suspended or deleted, and past the daily limit of invited addresses, which counts an addressonce however many Workspaces it names. When the answer of a request with an `Idempotency-Key`was lost on the server, a repeat answers what that request invited and sends no email
            # @param body Addresses to invite into several Workspaces of the Organization at once
            # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
            # @return a Fiber of created_organization_invitations
            def post(body, request_configuration = nil)
              raise StandardError, "body cannot be null" if body.nil?

              request_info = to_post_request_information(body, request_configuration)
              error_mapping = {}
              error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::CreatedOrganizationInvitations.create_from_discriminator_value(pn) }, error_mapping)
            end

            # Invite addresses into several Workspaces: each gets one email and one link that admits to allof them. A Workspace the address is already a member of is skipped and named. The Invitationswork while this token does. 404 for a Workspace that is not the Organization's; 409 for one thatis suspended or deleted, and past the daily limit of invited addresses, which counts an addressonce however many Workspaces it names. When the answer of a request with an `Idempotency-Key`was lost on the server, a repeat answers what that request invited and sends no email
            # @param body Addresses to invite into several Workspaces of the Organization at once
            # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
            # @return a request_information
            def to_post_request_information(body, request_configuration = nil)
              raise StandardError, "body cannot be null" if body.nil?

              request_info = MicrosoftKiotaAbstractions::RequestInformation.new
              unless request_configuration.nil?
                request_info.add_headers_from_raw_object(request_configuration.headers)
                request_info.add_request_options(request_configuration.options)
              end
              request_info.set_content_from_parsable(@request_adapter, "application/json", body)
              request_info.url_template = @url_template
              request_info.path_parameters = @path_parameters
              request_info.http_method = :POST
              request_info.headers.try_add("Accept", "application/json")
              request_info
            end

            # Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
            # @param raw_url The raw URL to use for the request builder.
            # @return a invitations_request_builder
            def with_url(raw_url)
              raise StandardError, "raw_url cannot be null" if raw_url.nil?

              InvitationsRequestBuilder.new(raw_url, @request_adapter)
            end
          end
        end
      end
    end
  end
end
