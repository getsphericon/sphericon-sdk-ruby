# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../../../models/models"
require_relative "./read/read_request_builder"
require_relative "./settle_overlap/settle_overlap_request_builder"
require_relative "./sync_runs/sync_runs_request_builder"
require_relative "./turn_off/turn_off_request_builder"
require_relative "./turn_on/turn_on_request_builder"

module Sphericon
  module Generated
    module Connections
      module Item
        module AdSpendReading
          # Builds and executes requests for operations under #connections#{connectionId}#ad-spend-reading
          class AdSpendReadingRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
            # The read property
            def read
              Sphericon::Generated::Connections::Item::AdSpendReading::Read::ReadRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The settleOverlap property
            def settle_overlap
              Sphericon::Generated::Connections::Item::AdSpendReading::SettleOverlap::SettleOverlapRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The syncRuns property
            def sync_runs
              Sphericon::Generated::Connections::Item::AdSpendReading::SyncRuns::SyncRunsRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The turnOff property
            def turn_off
              Sphericon::Generated::Connections::Item::AdSpendReading::TurnOff::TurnOffRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # The turnOn property
            def turn_on
              Sphericon::Generated::Connections::Item::AdSpendReading::TurnOn::TurnOnRequestBuilder.new(@path_parameters, @request_adapter)
            end

            # Instantiates a new AdSpendReadingRequestBuilder and sets the default values.
            # @param path_parameters Path parameters for the request
            # @param request_adapter The request adapter to use to execute the requests.
            # @return a void
            def initialize(path_parameters, request_adapter)
              super(path_parameters, request_adapter, "{+baseurl}/connections/{connectionId}/ad-spend-reading")
            end

            # Read whether and how the Connection's ad spend is read.
            # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
            # @return a Fiber of ad_spend_reading
            def get(request_configuration = nil)
              request_info = to_get_request_information(request_configuration)
              error_mapping = {}
              error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
              @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::AdSpendReading.create_from_discriminator_value(pn) }, error_mapping)
            end

            # Read whether and how the Connection's ad spend is read.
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

            # Returns a request builder with the provided arbitrary URL. Using this method means any other path or query parameters are ignored.
            # @param raw_url The raw URL to use for the request builder.
            # @return a ad_spend_reading_request_builder
            def with_url(raw_url)
              raise StandardError, "raw_url cannot be null" if raw_url.nil?

              AdSpendReadingRequestBuilder.new(raw_url, @request_adapter)
            end
          end
        end
      end
    end
  end
end
