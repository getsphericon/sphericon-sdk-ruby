# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "../../models/models"

module Sphericon
  module Generated
    module AdSpend
      module Batch
        # Builds and executes requests for operations under #ad-spend#batch
        class BatchRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
          # Instantiates a new BatchRequestBuilder and sets the default values.
          # @param path_parameters Path parameters for the request
          # @param request_adapter The request adapter to use to execute the requests.
          # @return a void
          def initialize(path_parameters, request_adapter)
            super(path_parameters, request_adapter, "{+baseurl}/ad-spend/batch")
          end

          # Keep what advertising campaigns spent, up to 1000 rows of a campaign and a day. A row you sendagain replaces the one before, so send the last days again whenever the platform corrects them. Aday the platform no longer reports is sent as a row that spent `0`. A Connection that reads the samecampaigns and days deletes your rows when a member chose so, and else both are added up.A row that breaks this schema, such as negative `clicks` or a too long `campaignId`, refuses thewhole request. A row refused for another reason does not stop the others. Two rows of one request for the same account,campaign and day are both refused: add up what they spent first.
          # @param body Request body for keeping ad spend in batch
          # @param request_configuration Configuration for the request such as headers, query parameters, and middleware options.
          # @return a Fiber of upsert_ad_spend_result
          def post(body, request_configuration = nil)
            raise StandardError, "body cannot be null" if body.nil?

            request_info = to_post_request_information(body, request_configuration)
            error_mapping = {}
            error_mapping["429"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
            error_mapping["XXX"] = ->(pn) { Sphericon::Generated::Models::ProblemDetails.create_from_discriminator_value(pn) }
            @request_adapter.send_async(request_info, ->(pn) { Sphericon::Generated::Models::UpsertAdSpendResult.create_from_discriminator_value(pn) }, error_mapping)
          end

          # Keep what advertising campaigns spent, up to 1000 rows of a campaign and a day. A row you sendagain replaces the one before, so send the last days again whenever the platform corrects them. Aday the platform no longer reports is sent as a row that spent `0`. A Connection that reads the samecampaigns and days deletes your rows when a member chose so, and else both are added up.A row that breaks this schema, such as negative `clicks` or a too long `campaignId`, refuses thewhole request. A row refused for another reason does not stop the others. Two rows of one request for the same account,campaign and day are both refused: add up what they spent first.
          # @param body Request body for keeping ad spend in batch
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
          # @return a batch_request_builder
          def with_url(raw_url)
            raise StandardError, "raw_url cannot be null" if raw_url.nil?

            BatchRequestBuilder.new(raw_url, @request_adapter)
          end
        end
      end
    end
  end
end
