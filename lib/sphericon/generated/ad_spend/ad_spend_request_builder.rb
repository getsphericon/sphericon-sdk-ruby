# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../models/models"
require_relative "./batch/batch_request_builder"
require_relative "./item/with_ad_spend_item_request_builder"

module Sphericon
  module Generated
    module AdSpend
      # Builds and executes requests for operations under #ad-spend
      class AdSpendRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
        # The batch property
        def batch
          Sphericon::Generated::AdSpend::Batch::BatchRequestBuilder.new(@path_parameters, @request_adapter)
        end

        # Gets an item from the Sphericon::Generated.adSpend.item collection
        # @param ad_spend_id Unique identifier: it stays when the row is sent again
        # @return a with_ad_spend_item_request_builder
        def by_ad_spend_id(ad_spend_id)
          raise StandardError, "ad_spend_id cannot be null" if ad_spend_id.nil?

          url_tpl_params = @path_parameters.clone
          url_tpl_params["adSpendId"] = ad_spend_id
          Sphericon::Generated::AdSpend::Item::WithAdSpendItemRequestBuilder.new(url_tpl_params, @request_adapter)
        end

        # Instantiates a new AdSpendRequestBuilder and sets the default values.
        # @param path_parameters Path parameters for the request
        # @param request_adapter The request adapter to use to execute the requests.
        # @return a void
        def initialize(path_parameters, request_adapter)
          super(path_parameters, request_adapter, "{+baseurl}/ad-spend{?from,page,pageSize,to}")
        end

        # List what advertising campaigns spent, a row for a campaign and a day, the latest day first
        # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
        # @return a Fiber of ad_spend_page
        def get(request_configuration = nil)
          request_info = to_get_request_information(request_configuration)
          error_mapping = {}
          error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
          error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
          @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::AdSpendPage.create_from_discriminator_value(pn) }, error_mapping)
        end

        # List what advertising campaigns spent, a row for a campaign and a day, the latest day first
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
        # @return a ad_spend_request_builder
        def with_url(raw_url)
          raise StandardError, "raw_url cannot be null" if raw_url.nil?

          AdSpendRequestBuilder.new(raw_url, @request_adapter)
        end

        # List what advertising campaigns spent, a row for a campaign and a day, the latest day first
        class AdSpendRequestBuilderGetQueryParameters
          # The first day to list
          attr_accessor :from

          # From 1; a page past the last one is empty
          attr_accessor :page

          # Most items on the page
          attr_accessor :page_size

          # The last day to list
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
