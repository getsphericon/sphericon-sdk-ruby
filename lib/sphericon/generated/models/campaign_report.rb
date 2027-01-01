# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # What each campaign cost and brought. The two rows of no campaign come first, when anythingcame to them, then the campaigns, the most spent first
      class CampaignReport
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel
        include MicrosoftKiotaAbstractions::AdditionalDataHolder

        # How many days before an Order its source may be
        def ad_window_days
          @backing_store.get("adWindowDays")
        end

        def ad_window_days=(value)
          @backing_store.set("adWindowDays", value)
        end

        # Stores additional data not described in the OpenAPI description found when deserializing. Can be used for serialization as well.
        def additional_data
          @backing_store.get("AdditionalData")
        end

        def additional_data=(value)
          @backing_store.set("AdditionalData", value)
        end

        # False when the visits of the period, or its leads, name more than 10,000 campaigns: only the most visited ofthem have a row then, and no campaign is told to have no visits
        def all_visits_read
          @backing_store.get("allVisitsRead")
        end

        def all_visits_read=(value)
          @backing_store.set("allVisitsRead", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # The items of the page, in the order of the list
        def items
          @backing_store.get("items")
        end

        def items=(value)
          @backing_store.set("items", value)
        end

        # Orders placed in the period in another currency, in no figure
        def other_currency_orders
          @backing_store.get("otherCurrencyOrders")
        end

        def other_currency_orders=(value)
          @backing_store.set("otherCurrencyOrders", value)
        end

        # How many campaigns have an `overlap`
        def overlapping_campaigns
          @backing_store.get("overlappingCampaigns")
        end

        def overlapping_campaigns=(value)
          @backing_store.set("overlappingCampaigns", value)
        end

        # The period asked for
        def period
          @backing_store.get("period")
        end

        def period=(value)
          @backing_store.set("period", value)
        end

        # The currency of every `revenue`; null until the first Order or an owner or admin sets it
        def reporting_currency
          @backing_store.get("reportingCurrency")
        end

        def reporting_currency=(value)
          @backing_store.set("reportingCurrency", value)
        end

        # The rows of every page together, each Order once
        def total
          @backing_store.get("total")
        end

        def total=(value)
          @backing_store.set("total", value)
        end

        # How many items the whole list holds, whatever the page
        def total_items
          @backing_store.get("totalItems")
        end

        def total_items=(value)
          @backing_store.set("totalItems", value)
        end

        # How many pages the list holds at this `pageSize`; 0 for an empty list
        def total_pages
          @backing_store.get("totalPages")
        end

        def total_pages=(value)
          @backing_store.set("totalPages", value)
        end

        # Instantiates a new CampaignReport and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
          @backing_store.set("AdditionalData", {})
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a campaign_report
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          CampaignReport.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "adWindowDays" => ->(n) { @backing_store.set("adWindowDays", n.get_number_value) },
            "allVisitsRead" => ->(n) { @backing_store.set("allVisitsRead", n.get_boolean_value) },
            "items" => ->(n) { @backing_store.set("items", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::CampaignRow.create_from_discriminator_value(pn) })) },
            "otherCurrencyOrders" => ->(n) { @backing_store.set("otherCurrencyOrders", n.get_collection_of_object_values(->(pn) { Sphericon::Generated::Models::CampaignOrdersInCurrency.create_from_discriminator_value(pn) })) },
            "overlappingCampaigns" => ->(n) { @backing_store.set("overlappingCampaigns", n.get_number_value) },
            "period" => ->(n) { @backing_store.set("period", n.get_object_value(->(pn) { Sphericon::Generated::Models::AnalyticsDays.create_from_discriminator_value(pn) })) },
            "reportingCurrency" => ->(n) { @backing_store.set("reportingCurrency", n.get_object_value(->(pn) { Sphericon::Generated::Models::CurrencyCode.create_from_discriminator_value(pn) })) },
            "total" => ->(n) { @backing_store.set("total", n.get_object_value(->(pn) { Sphericon::Generated::Models::CampaignFigures.create_from_discriminator_value(pn) })) },
            "totalItems" => ->(n) { @backing_store.set("totalItems", n.get_number_value) },
            "totalPages" => ->(n) { @backing_store.set("totalPages", n.get_number_value) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_number_value("adWindowDays", @backing_store.get("adWindowDays"))
          writer.write_boolean_value("allVisitsRead", @backing_store.get("allVisitsRead"))
          writer.write_collection_of_object_values("items", @backing_store.get("items"))
          writer.write_collection_of_object_values("otherCurrencyOrders", @backing_store.get("otherCurrencyOrders"))
          writer.write_number_value("overlappingCampaigns", @backing_store.get("overlappingCampaigns"))
          writer.write_object_value("period", @backing_store.get("period"))
          writer.write_object_value("reportingCurrency", @backing_store.get("reportingCurrency"))
          writer.write_object_value("total", @backing_store.get("total"))
          writer.write_number_value("totalItems", @backing_store.get("totalItems"))
          writer.write_number_value("totalPages", @backing_store.get("totalPages"))
          writer.write_additional_data(@backing_store.get("AdditionalData"))
        end
      end
    end
  end
end
