# frozen_string_literal: true

require "microsoft_kiota_abstractions"
require_relative "./ad_links/ad_links_request_builder"
require_relative "./campaigns/campaigns_request_builder"
require_relative "./overview/overview_request_builder"

module Sphericon
  module Generated
    module Analytics
      # Builds and executes requests for operations under #analytics
      class AnalyticsRequestBuilder < MicrosoftKiotaAbstractions::BaseRequestBuilder
        # The adLinks property
        def ad_links
          Sphericon::Generated::Analytics::AdLinks::AdLinksRequestBuilder.new(@path_parameters, @request_adapter)
        end

        # The campaigns property
        def campaigns
          Sphericon::Generated::Analytics::Campaigns::CampaignsRequestBuilder.new(@path_parameters, @request_adapter)
        end

        # The overview property
        def overview
          Sphericon::Generated::Analytics::Overview::OverviewRequestBuilder.new(@path_parameters, @request_adapter)
        end

        # Instantiates a new AnalyticsRequestBuilder and sets the default values.
        # @param path_parameters Path parameters for the request
        # @param request_adapter The request adapter to use to execute the requests.
        # @return a void
        def initialize(path_parameters, request_adapter)
          super(path_parameters, request_adapter, "{+baseurl}/analytics")
        end
      end
    end
  end
end
