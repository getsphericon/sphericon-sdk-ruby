# frozen_string_literal: true

module Sphericon
  module Generated
    module Models
      # System Event actions that may be a Result on at least one Channel (ADR 0404): those a goal mayname, less every Event about a message.
      WorkspaceResultAction = {
        Onsite_formClicked: "onsite_form.clicked",
        Onsite_formSubmitted: "onsite_form.submitted",
        ContactCreated: "contact.created",
        EmailConfirmed: "email.confirmed",
        EmailVerified: "email.verified",
        ContactTagged: "contact.tagged",
        ContactUntagged: "contact.untagged",
        ContactField_changed: "contact.field_changed",
        AutomationEnrolled: "automation.enrolled",
        AutomationCompleted: "automation.completed",
        AutomationGoal_reached: "automation.goal_reached",
        AutomationExited: "automation.exited",
        TelegramBound: "telegram.bound",
        SmsConfirmed: "sms.confirmed",
        WhatsappConfirmed: "whatsapp.confirmed",
        WhatsappNumber_changed: "whatsapp.number_changed",
        WhatsappEngagement_tracking_granted: "whatsapp.engagement_tracking_granted",
        WhatsappEngagement_tracking_denied: "whatsapp.engagement_tracking_denied",
        EmailEngagement_tracking_granted: "email.engagement_tracking_granted",
        EmailEngagement_tracking_denied: "email.engagement_tracking_denied",
        SmsEngagement_tracking_granted: "sms.engagement_tracking_granted",
        SmsEngagement_tracking_denied: "sms.engagement_tracking_denied",
        TelegramEngagement_tracking_granted: "telegram.engagement_tracking_granted",
        TelegramEngagement_tracking_denied: "telegram.engagement_tracking_denied"
      }.freeze
    end
  end
end
