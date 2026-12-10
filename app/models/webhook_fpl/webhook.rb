module WebhookFpl
  class Webhook < ApplicationRecord
    self.table_name = 'fpl_webhooks'

    belongs_to :project
  end
end
