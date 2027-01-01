# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # What brought a contact: an ad (`paid_*`), an unpaid search result, a link in a social network or an email, a broadcast or automation of this workspace (`message`), an AI assistant, another site (`referral`), or nothing that is known of the visit (`direct`)
      ContactSourceKind = {
        Paid_search: "paid_search",
        Paid_social: "paid_social",
        Paid_other: "paid_other",
        Organic_search: "organic_search",
        Organic_social: "organic_social",
        Email: "email",
        Message: "message",
        Ai_assistant: "ai_assistant",
        Referral: "referral",
        Direct: "direct"
      }.freeze
    end
  end
end
