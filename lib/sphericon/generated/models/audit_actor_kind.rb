# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # Who performed an audited change: the kinds of actor /ui, /ui-staff and /api share; the Staff consolespreads them and names one more
      AuditActorKind = {
        User: "user",
        Api_token: "api_token",
        Organization_token: "organization_token",
        Staff: "staff",
        System: "system"
      }.freeze
    end
  end
end
