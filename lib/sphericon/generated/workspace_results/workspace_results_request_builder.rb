# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../models/models"
require_relative "./item/with_result_item_request_builder"
require_relative "./reorder/reorder_request_builder"
require_relative "./suggestions/suggestions_request_builder"

module Sphericon
  module Generated
    module WorkspaceResults
      # Builds and executes requests for operations under #workspace-results
      class WorkspaceResultsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
        # The reorder property
        def reorder
          Sphericon::Generated::WorkspaceResults::Reorder::ReorderRequestBuilder.new(@path_parameters, @request_adapter)
        end

        # The suggestions property
        def suggestions
          Sphericon::Generated::WorkspaceResults::Suggestions::SuggestionsRequestBuilder.new(@path_parameters, @request_adapter)
        end

        # Gets an item from the Sphericon::Generated.workspaceResults.item collection
        # @param result_id Unique identifier
        # @return a with_result_item_request_builder
        def by_result_id(result_id)
          raise StandardError, "result_id cannot be null" if result_id.nil?

          url_tpl_params = @path_parameters.clone
          url_tpl_params["resultId"] = result_id
          Sphericon::Generated::WorkspaceResults::Item::WithResultItemRequestBuilder.new(url_tpl_params, @request_adapter)
        end

        # Instantiates a new WorkspaceResultsRequestBuilder and sets the default values.
        # @param path_parameters Path parameters for the request
        # @param request_adapter The request adapter to use to execute the requests.
        # @return a void
        def initialize(path_parameters, request_adapter)
          super(path_parameters, request_adapter, "{+baseurl}/workspace-results")
        end

        # List the Workspace's Results list: every Result, in its order, in one answer
        # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
        # @return a Fiber of workspace_result_list
        def get(request_configuration = nil)
          request_info = to_get_request_information(request_configuration)
          error_mapping = {}
          error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
          error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
          @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::WorkspaceResultList.create_from_discriminator_value(pn) }, error_mapping)
        end

        # Add a Result to the end of the Results list. Past Events are counted in the background: figures are partial while `counting` is not null. Refused with 409 when the list already holds 20 Results (`invalid_state`) or one of the name, and with 400 when the matcher cannot be a Result's
        # @param body Request body for adding a Result, which goes after the others
        # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
        # @return a Fiber of workspace_result_resource
        def post(body, request_configuration = nil)
          raise StandardError, "body cannot be null" if body.nil?

          request_info = to_post_request_information(body, request_configuration)
          error_mapping = {}
          error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
          error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
          @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::WorkspaceResultResource.create_from_discriminator_value(pn) }, error_mapping)
        end

        # List the Workspace's Results list: every Result, in its order, in one answer
        # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
        # @return a request_information
        def to_get_request_information(request_configuration = nil)
          request_info = MicrosoftKiotaAbstractions::RequestInformation.new
          unless request_configuration.nil?
            request_info.add_headers_from_raw_object(request_configuration.headers)
            request_info.add_request_options(request_configuration.options)
          end
          request_info.url_template = @url_template
          request_info.path_parameters = @path_parameters
          request_info.http_method = :GET
          request_info.headers.try_add("Accept", "application/json")
          request_info
        end

        # Add a Result to the end of the Results list. Past Events are counted in the background: figures are partial while `counting` is not null. Refused with 409 when the list already holds 20 Results (`invalid_state`) or one of the name, and with 400 when the matcher cannot be a Result's
        # @param body Request body for adding a Result, which goes after the others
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
        # @return a workspace_results_request_builder
        def with_url(raw_url)
          raise StandardError, "raw_url cannot be null" if raw_url.nil?

          WorkspaceResultsRequestBuilder.new(raw_url, @request_adapter)
        end
      end
    end
  end
end
