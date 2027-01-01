# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # A trait of an item worth the importer's attention; the contact is stored all the same.`disposable_email`: an address at a throwaway mailbox provider. `role_email`: an address of afunction rather than a person, such as `info@` or `sales@`. `email_typo`: an address whose domainlooks like a typo of a big mailbox domain; it is never corrected, and `suggestedEmail` holds thelikely address. `consent_time_in_future`: a consent's`occurredAt` was in the future, so it was dropped and the consent recorded as given now.`keys_name_two_contacts`: another contact holds the item's `email` or `phone`. Each taken keywas left out, even if the matched contact had none. A skipped email verifies neither contact.`phone_consent_not_carried`: the item replaced a `phone`that had a confirmation and the new number has none, so consent to texts did not move with it andtexts to the contact stop until the new number is confirmed; the item is written, and the oldnumber keeps its confirmation. To avoid it, send `smsConsent` or `whatsappConsent` with the new number, or ask theperson to confirm it. A changed `email` raises no such warning.`email_not_verified`: the item gave the contact an email address it did not have, and nobody has saidthat it is the person's; `emailConsent` does not say so. Marketing email skips the address while theWorkspace's `requireVerifiedAddress` is on. Once your site has verified it, send`emailVerified: true` with the `email`.
      ContactBatchWarning = {
        Disposable_email: "disposable_email",
        Role_email: "role_email",
        Email_typo: "email_typo",
        Consent_time_in_future: "consent_time_in_future",
        Keys_name_two_contacts: "keys_name_two_contacts",
        Phone_consent_not_carried: "phone_consent_not_carried",
        Email_not_verified: "email_not_verified"
      }.freeze
    end
  end
end
