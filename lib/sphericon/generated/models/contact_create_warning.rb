# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # What of a new contact is worth a look; the contact is created all the same.`email_not_verified`: nobody has said that its email address is the person's. Marketing email skipsthe address while the Workspace's `requireVerifiedAddress` is on. Once your site has verified it, send`emailVerified: true` with the `email`. `email_typo`: the address's domain looks like a typo of a bigmailbox domain; it is never corrected, and `suggestedEmail` holds the likely address.
      ContactCreateWarning = {
        Email_not_verified: "email_not_verified",
        Email_typo: "email_typo"
      }.freeze
    end
  end
end
