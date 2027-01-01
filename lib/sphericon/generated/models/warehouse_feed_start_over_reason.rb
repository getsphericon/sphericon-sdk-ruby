# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # Why a table is loaded anew: it stood still for longer than deletions are remembered, the Instance's own database was moved to another server or restored from a backup, the table was dropped from the customer's database, somebody asked for it, or a new version of the app writes columns that the rows sent before lack.
      WarehouseFeedStartOverReason = {
        Stood_still: "stood_still",
        Database_moved: "database_moved",
        Table_missing: "table_missing",
        By_hand: "by_hand",
        Columns_gained: "columns_gained"
      }.freeze
    end
  end
end
