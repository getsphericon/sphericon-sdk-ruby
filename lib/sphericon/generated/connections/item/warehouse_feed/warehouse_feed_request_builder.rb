# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../../../models/models"
require_relative "./load/load_request_builder"
require_relative "./pause/pause_request_builder"
require_relative "./resume/resume_request_builder"
require_relative "./start_over/start_over_request_builder"
require_relative "./sync_runs/sync_runs_request_builder"
require_relative "./turn_off/turn_off_request_builder"
require_relative "./turn_on/turn_on_request_builder"

module Sphericon
  module Generated
    module Connections
      module Item
        module WarehouseFeed
          # Builds and executes requests for operations under #connections#{connectionId}#warehouse-feed
          class WarehouseFeedRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
            # The load property
            def load
              Sphericon::Generated::Connections::Item::WarehouseFeed::Load::LoadRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The pause property
            def pause
              Sphericon::Generated::Connections::Item::WarehouseFeed::Pause::PauseRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The resume property
            def resume
              Sphericon::Generated::Connections::Item::WarehouseFeed::Resume::ResumeRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The startOver property
            def start_over
              Sphericon::Generated::Connections::Item::WarehouseFeed::StartOver::StartOverRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The syncRuns property
            def sync_runs
              Sphericon::Generated::Connections::Item::WarehouseFeed::SyncRuns::SyncRunsRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The turnOff property
            def turn_off
              Sphericon::Generated::Connections::Item::WarehouseFeed::TurnOff::TurnOffRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The turnOn property
            def turn_on
              Sphericon::Generated::Connections::Item::WarehouseFeed::TurnOn::TurnOnRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # Instantiates a new WarehouseFeedRequestBuilder and sets the default values.
            # @param path_parameters Path parameters for the request
            # @param request_adapter The request adapter to use to execute the requests.
            # @return a void
            def initialize(path_parameters, request_adapter)
              super(path_parameters, request_adapter, "{+baseurl}/connections/{connectionId}/warehouse-feed")
            end

            # Read the state of the Connection's Warehouse feed.
            # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
            # @return a Fiber of warehouse_feed
            def get(request_configuration = nil)
              request_info = to_get_request_information(request_configuration)
              error_mapping = {}
              error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::WarehouseFeed.create_from_discriminator_value(pn) }, error_mapping)
            end

            # Change how often the tables are loaded.
            # @param body The request body
            # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
            # @return a Fiber of warehouse_feed
            def patch(body, request_configuration = nil)
              raise StandardError, "body cannot be null" if body.nil?

              request_info = to_patch_request_information(body, request_configuration)
              error_mapping = {}
              error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::WarehouseFeed.create_from_discriminator_value(pn) }, error_mapping)
            end

            # Read the state of the Connection's Warehouse feed.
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

            # Change how often the tables are loaded.
            # @param body The request body
            # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
            # @return a request_information
            def to_patch_request_information(body, request_configuration = nil)
              raise StandardError, "body cannot be null" if body.nil?

              request_info = MicrosoftKiotaAbstractions::RequestInformation.new
              unless request_configuration.nil?
                request_info.add_headers_from_raw_object(request_configuration.headers)
                request_info.add_request_options(request_configuration.options)
              end
              request_info.set_content_from_parsable(@request_adapter, "application/merge-patch+json", body)
              request_info.url_template = @url_template
              request_info.path_parameters = @path_parameters
              request_info.http_method = :PATCH
              request_info.headers.try_add("Accept", "application/json")
              request_info
            end

            # Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
            # @param raw_url The raw URL to use for the request builder.
            # @return a warehouse_feed_request_builder
            def with_url(raw_url)
              raise StandardError, "raw_url cannot be null" if raw_url.nil?

              WarehouseFeedRequestBuilder.new(raw_url, @request_adapter)
            end
          end
        end
      end
    end
  end
end
