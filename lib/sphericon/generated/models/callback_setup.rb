# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # How the callbacks of an SMS or a WhatsApp sender reach the Integration's hook (ADR 0308).
      CallbackSetup = {
        Registered: "registered",
        Manual: "manual",
        None: "none"
      }.freeze
    end
  end
end
