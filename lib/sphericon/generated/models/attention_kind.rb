# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # What a Needs attention item is about
      AttentionKind = {
        SendingDomainVerificationLost: "sendingDomainVerificationLost",
        SendingDomainEnvelopeBroken: "sendingDomainEnvelopeBroken",
        ConnectionProviderStopped: "connectionProviderStopped",
        ConnectionProviderRefused: "connectionProviderRefused",
        IntegrationProviderRefused: "integrationProviderRefused",
        ConnectionSettingsUnusable: "connectionSettingsUnusable",
        ConnectionImportStreamNotOffered: "connectionImportStreamNotOffered",
        ConnectionTopicNotOffered: "connectionTopicNotOffered",
        BroadcastHeld: "broadcastHeld",
        AutomationCannotSend: "automationCannotSend",
        DeliverabilityWarning: "deliverabilityWarning",
        SendCapSpent: "sendCapSpent",
        ProviderLimitSpent: "providerLimitSpent",
        ScheduledBroadcastOverSendCap: "scheduledBroadcastOverSendCap",
        ScheduledBroadcastOverProviderLimit: "scheduledBroadcastOverProviderLimit",
        ConnectionProviderProbation: "connectionProviderProbation",
        ConnectionProviderSandbox: "connectionProviderSandbox",
        ConnectionProviderSilent: "connectionProviderSilent",
        EnrollmentsFailed: "enrollmentsFailed",
        BroadcastFailed: "broadcastFailed",
        WebhookDisabled: "webhookDisabled",
        WebhookDeliveriesLate: "webhookDeliveriesLate",
        WarehouseFeedFailing: "warehouseFeedFailing",
        AdSpendReadingFailing: "adSpendReadingFailing",
        AdSpendOverlap: "adSpendOverlap",
        SendingDomainNotBulkReady: "sendingDomainNotBulkReady",
        IntegrationNoInboundAdapter: "integrationNoInboundAdapter",
        IntegrationSilentIngestHook: "integrationSilentIngestHook",
        IntegrationNumberlessMessages: "integrationNumberlessMessages",
        PostalAddressMissing: "postalAddressMissing",
        ConsentStatementMissing: "consentStatementMissing",
        VerifiedAddressRuleHeldBack: "verifiedAddressRuleHeldBack",
        NotifyCapReached: "notifyCapReached",
        MailboxProviderRejectsSendingDomain: "mailboxProviderRejectsSendingDomain",
        EventSourceQuiet: "eventSourceQuiet",
        AutomationTriggerQuiet: "automationTriggerQuiet"
      }.freeze
    end
  end
end
