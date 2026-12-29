# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # Why a delivery to a webhook endpoint failed. A closed set: `timeout` (no answer intime), `blocked_address` (the URL names an address this instance does not permit),`http_status` (a non-2xx answer, see `status`), `dns` (the host name did not resolve),`connection_refused` (nothing accepts connections on the port), `connection_reset` (theconnection was reset or closed before an answer), `tls` (the handshake failed or thecertificate was not accepted), `protocol` (the answer is not HTTP) and `network` (anyother transport failure).
      WebhookErrorKind = {
        Timeout: "timeout",
        Blocked_address: "blocked_address",
        Http_status: "http_status",
        Dns: "dns",
        Connection_refused: "connection_refused",
        Connection_reset: "connection_reset",
        Tls: "tls",
        Protocol: "protocol",
        Network: "network"
      }.freeze
    end
  end
end
