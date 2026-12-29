# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # Why an Enrollment failed. A closed set: `invalid_body` (an HTTP step's body did not renderto valid JSON), `execution` (another Step execution failure) and the kinds of a failed call,as WebhookErrorKind names them (`status` goes with `http_status`).
      EnrollmentFailureKind = {
        Timeout: "timeout",
        Blocked_address: "blocked_address",
        Http_status: "http_status",
        Dns: "dns",
        Connection_refused: "connection_refused",
        Connection_reset: "connection_reset",
        Tls: "tls",
        Protocol: "protocol",
        Network: "network",
        Execution: "execution",
        Invalid_body: "invalid_body"
      }.freeze
    end
  end
end
