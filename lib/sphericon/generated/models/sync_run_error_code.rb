# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # Why a read of a Sync run failed, from the app's own closed set.
      SyncRunErrorCode = {
        Authorization_rejected: "authorization_rejected",
        Permission_denied: "permission_denied",
        Setup_required: "setup_required",
        Settings_rejected: "settings_rejected",
        Foreign_tables: "foreign_tables",
        Records_rejected: "records_rejected",
        Stream_unsupported: "stream_unsupported",
        Service_unavailable: "service_unavailable",
        Request_refused: "request_refused"
      }.freeze
    end
  end
end
