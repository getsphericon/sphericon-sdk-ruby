# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # How an email address was verified (ADR 0428). `person`: the person confirmed it from an email sentto it. `server`: the customer's server said so. `import`: an import said so. `connection`:somebody vouched for the subscribers of a connected service.
      EmailVerifiedVia = {
        Person: "person",
        Server: "server",
        Import: "import",
        Connection: "connection"
      }.freeze
    end
  end
end
