# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # A trait of an accepted Event worth the importer's attention. `contact_not_found`: the Event wasrecorded without a Contact, because its keys name none, and it is not linked to one later. Only abackfilled Event can have it: a live one creates the Contact.
      EventWarning = {
        Contact_not_found: "contact_not_found"
      }.freeze
    end
  end
end
