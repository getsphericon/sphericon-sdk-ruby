# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # A Channel a Sending window holds (ADR 0134): SMS and WhatsApp, since email and Telegram go out atany hour
      SendingWindowChannel = {
        Sms: "sms",
        Whatsapp: "whatsapp"
      }.freeze
    end
  end
end
