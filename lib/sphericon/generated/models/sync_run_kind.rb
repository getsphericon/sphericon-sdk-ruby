# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # What runs: a Member's import, the schedule's reconciliation, a load of a Warehouse feed, or a read of ad spend.
      SyncRunKind = {
        Import: "import",
        Reconciliation: "reconciliation",
        Warehouse_feed: "warehouse_feed",
        Ad_spend: "ad_spend"
      }.freeze
    end
  end
end
