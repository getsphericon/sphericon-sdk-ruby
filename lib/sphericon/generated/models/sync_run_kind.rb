# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # What runs: a Member's import, the schedule's reconciliation, or a load of a Warehouse feed.
      SyncRunKind = {
        Import: "import",
        Reconciliation: "reconciliation",
        Warehouse_feed: "warehouse_feed"
      }.freeze
    end
  end
end
