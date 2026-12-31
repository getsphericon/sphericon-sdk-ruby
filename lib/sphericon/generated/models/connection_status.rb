# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # The one status of a Connection, in the order it is decided: the first that holds (ADR 0327).
      ConnectionStatus = {
        Paused: "paused",
        Settings_unusable: "settings_unusable",
        Provider_stopped: "provider_stopped",
        Provider_refused: "provider_refused",
        Needs_attention: "needs_attention",
        Needs_setup: "needs_setup",
        Working: "working"
      }.freeze
    end
  end
end
