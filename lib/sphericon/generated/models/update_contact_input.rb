# frozen_string_literal: true

require "microsoft_kiota_abstractions"

module Sphericon
  module Generated
    module Models
      # Request body for updating a contact, a JSON Merge Patch (ADR 0222): a field it leaves out keepsits value and `null` clears it. The Contact's Revision is the request's `If-Match`, not a field.
      class UpdateContactInput
        include MicrosoftKiotaAbstractions::Parsable
        include MicrosoftKiotaAbstractions::BackedModel

        # https URL of the photo
        def avatar
          @backing_store.get("avatar")
        end

        def avatar=(value)
          @backing_store.set("avatar", value)
        end

        # Stores model information.
        attr_accessor :backing_store

        # Date of birth
        def birthday
          @backing_store.get("birthday")
        end

        def birthday=(value)
          @backing_store.set("birthday", value)
        end

        # City
        def city
          @backing_store.get("city")
        end

        def city=(value)
          @backing_store.set("city", value)
        end

        # ISO 3166-1 alpha-2 country code
        def country
          @backing_store.get("country")
        end

        def country=(value)
          @backing_store.set("country", value)
        end

        # Custom field values by machine key. A new key's first value sets its type: a boolean,a number, a date (`2026-01-15T10:00:00Z`, or `2026-01-15T10:00:00` and `2026-01-15` in theWorkspace time zone) or text. Send a date without time as `YYYY-MM-DD`, not a JavaScript`Date`, which may shift the day
        def custom_fields
          @backing_store.get("customFields")
        end

        def custom_fields=(value)
          @backing_store.set("customFields", value)
        end

        # Email address — an alias key
        def email
          @backing_store.get("email")
        end

        def email=(value)
          @backing_store.set("email", value)
        end

        # `true`: your site verified that the `email` beside it is the person's, not a consent;refused without one. `false` takes it back, refused when the contact has none. A new `email`starts unverified
        def email_verified
          @backing_store.get("emailVerified")
        end

        def email_verified=(value)
          @backing_store.set("emailVerified", value)
        end

        # First name
        def first_name
          @backing_store.get("firstName")
        end

        def first_name=(value)
          @backing_store.set("firstName", value)
        end

        # Last name
        def last_name
          @backing_store.get("lastName")
        end

        def last_name=(value)
          @backing_store.set("lastName", value)
        end

        # BCP 47 tag of the contact's language
        def locale
          @backing_store.get("locale")
        end

        def locale=(value)
          @backing_store.set("locale", value)
        end

        # Phone number — an alias key, stored in E.164 (`+14155550100`). Without a country code it isread with the contact's `country`; refused on `phone` if it does not parse
        def phone
          @backing_store.get("phone")
        end

        def phone=(value)
          @backing_store.set("phone", value)
        end

        # The customer's own user id — an alias key
        def subject_id
          @backing_store.get("subjectId")
        end

        def subject_id=(value)
          @backing_store.set("subjectId", value)
        end

        # IANA time zone
        def time_zone
          @backing_store.get("timeZone")
        end

        def time_zone=(value)
          @backing_store.set("timeZone", value)
        end

        # Instantiates a new UpdateContactInput and sets the default values.
        # @return a void
        def initialize
          @backing_store = MicrosoftKiotaAbstractions::BackingStoreFactorySingleton.instance.create_backing_store
        end

        # Creates a new instance of the appropriate class based on discriminator value
        # @param parse_node The parse node to use to read the discriminator value and create the object
        # @return a update_contact_input
        def self.create_from_discriminator_value(parse_node)
          raise StandardError, "parse_node cannot be null" if parse_node.nil?

          UpdateContactInput.new
        end

        # The deserialization information for the current model
        # @return a i_dictionary
        def get_field_deserializers
          {
            "avatar" => ->(n) { @backing_store.set("avatar", n.get_object_value(->(pn) { Sphericon::Generated::Models::ImageUrl.create_from_discriminator_value(pn) })) },
            "birthday" => ->(n) { @backing_store.set("birthday", n.get_object_value(->(pn) { Sphericon::Generated::Models::UpdateContactInputBirthday.create_from_discriminator_value(pn) })) },
            "city" => ->(n) { @backing_store.set("city", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactCity.create_from_discriminator_value(pn) })) },
            "country" => ->(n) { @backing_store.set("country", n.get_object_value(->(pn) { Sphericon::Generated::Models::CountryCode.create_from_discriminator_value(pn) })) },
            "customFields" => ->(n) { @backing_store.set("customFields", n.get_object_value(->(pn) { Sphericon::Generated::Models::JsonObject.create_from_discriminator_value(pn) })) },
            "email" => ->(n) { @backing_store.set("email", n.get_object_value(->(pn) { Sphericon::Generated::Models::EmailAddress.create_from_discriminator_value(pn) })) },
            "emailVerified" => ->(n) { @backing_store.set("emailVerified", n.get_boolean_value) },
            "firstName" => ->(n) { @backing_store.set("firstName", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactName.create_from_discriminator_value(pn) })) },
            "lastName" => ->(n) { @backing_store.set("lastName", n.get_object_value(->(pn) { Sphericon::Generated::Models::ContactName.create_from_discriminator_value(pn) })) },
            "locale" => ->(n) { @backing_store.set("locale", n.get_object_value(->(pn) { Sphericon::Generated::Models::LocaleTag.create_from_discriminator_value(pn) })) },
            "phone" => ->(n) { @backing_store.set("phone", n.get_object_value(->(pn) { Sphericon::Generated::Models::UpdateContactInputPhone.create_from_discriminator_value(pn) })) },
            "subjectId" => ->(n) { @backing_store.set("subjectId", n.get_object_value(->(pn) { Sphericon::Generated::Models::UpdateContactInputSubjectId.create_from_discriminator_value(pn) })) },
            "timeZone" => ->(n) { @backing_store.set("timeZone", n.get_object_value(->(pn) { Sphericon::Generated::Models::TimeZoneName.create_from_discriminator_value(pn) })) }
          }
        end

        # Serializes information the current object
        # @param writer Serialization writer to use to serialize this model
        # @return a void
        def serialize(writer)
          raise StandardError, "writer cannot be null" if writer.nil?

          writer.write_object_value("avatar", @backing_store.get("avatar"))
          writer.write_object_value("birthday", @backing_store.get("birthday"))
          writer.write_object_value("city", @backing_store.get("city"))
          writer.write_object_value("country", @backing_store.get("country"))
          writer.write_object_value("customFields", @backing_store.get("customFields"))
          writer.write_object_value("email", @backing_store.get("email"))
          writer.write_boolean_value("emailVerified", @backing_store.get("emailVerified"))
          writer.write_object_value("firstName", @backing_store.get("firstName"))
          writer.write_object_value("lastName", @backing_store.get("lastName"))
          writer.write_object_value("locale", @backing_store.get("locale"))
          writer.write_object_value("phone", @backing_store.get("phone"))
          writer.write_object_value("subjectId", @backing_store.get("subjectId"))
          writer.write_object_value("timeZone", @backing_store.get("timeZone"))
        end
      end
    end
  end
end
