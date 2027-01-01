# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../../models/models"

module Sphericon
  module Generated
    module Analytics
      module Campaigns
        # Builds and executes requests for operations under #analytics#campaigns
        class CampaignsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
          # Instantiates a new CampaignsRequestBuilder and sets the default values.
          # @param path_parameters Path parameters for the request
          # @param request_adapter The request adapter to use to execute the requests.
          # @return a void
          def initialize(path_parameters, request_adapter)
            super(path_parameters, request_adapter, "{+baseurl}/analytics/campaigns{?from,page,pageSize,to}")
          end

          # Read what each campaign cost and brought over a period, the last 30 days without dates. An Orderbelongs to the last source before it that is not direct, within the Ad window. This is another rulethan that of `attributedRevenue`, the credit of messages: an Order may stand in both, so never addthe two up. Never add up amounts of two currencies.
          # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
          # @return a Fiber of campaign_report
          def get(request_configuration = nil)
            request_info = to_get_request_information(request_configuration)
            error_mapping = {}
            error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
            error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
            @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::CampaignReport.create_from_discriminator_value(pn) }, error_mapping)
          end

          # Read what each campaign cost and brought over a period, the last 30 days without dates. An Orderbelongs to the last source before it that is not direct, within the Ad window. This is another rulethan that of `attributedRevenue`, the credit of messages: an Order may stand in both, so never addthe two up. Never add up amounts of two currencies.
          # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
          # @return a request_information
          def to_get_request_information(request_configuration = nil)
            request_info = MicrosoftKiotaAbstractions::RequestInformation.new
            unless request_configuration.nil?
              request_info.add_headers_from_raw_object(request_configuration.headers)
              request_info.set_query_string_parameters_from_raw_object(request_configuration.query_parameters)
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
          # @return a campaigns_request_builder
          def with_url(raw_url)
            raise StandardError, "raw_url cannot be null" if raw_url.nil?

            CampaignsRequestBuilder.new(raw_url, @request_adapter)
          end

          # Read what each campaign cost and brought over a period, the last 30 days without dates. An Orderbelongs to the last source before it that is not direct, within the Ad window. This is another rulethan that of `attributedRevenue`, the credit of messages: an Order may stand in both, so never addthe two up. Never add up amounts of two currencies.
          class CampaignsRequestBuilderGetQueryParameters
            # The first Report day, a date in the Workspace time zone. Without it, the 30 days that end on `to`.
            attr_accessor :from

            # From 1; a page past the last one is empty
            attr_accessor :page

            # Most items on the page
            attr_accessor :page_size

            # The last Report day, included, at most 366 days from `from`. Not after today, and today without it.
            attr_accessor :to

            # Maps the query parameters names to their encoded names for the URI template parsing.
            # @param original_name The original query parameter name in the class.
            # @return a string
            def get_query_parameter(original_name)
              raise StandardError, "original_name cannot be null" if original_name.nil?

              case original_name
              when "page_size"
                "pageSize"
              else
                original_name
              end
            end
          end
        end
      end
    end
  end
end
