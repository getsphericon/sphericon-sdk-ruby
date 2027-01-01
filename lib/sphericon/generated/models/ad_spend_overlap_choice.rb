# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # What becomes of ad spend given by hand, by file or through the API for the campaigns and days a Connection reads. It holds for the places of `overlap` and for every read from then on, and any other place is asked about.
      AdSpendOverlapChoice = {
        Replace: "replace",
        Add: "add"
      }.freeze
    end
  end
end
