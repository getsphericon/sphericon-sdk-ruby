# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # How far a table has come: `first` until the whole history is in it, then `following`. `again` while everything is loaded into a new table that then takes the place of this one: until then this one stays as it was, or is absent if it was dropped.
      WarehouseFeedLoadState = {
        First: "first",
        Following: "following",
        Again: "again"
      }.freeze
    end
  end
end
