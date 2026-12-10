Redmine::Plugin.register :webhook_fpl do
  name 'Webhooks!'
  author 'Michał Wlazło'
  description 'This is a plugin for Redmine that adds Discord webhook support'
  version '1.1.0'
  url 'https://github.com/fumple/redmine_webhook_fpl'
  author_url 'https://github.com/fumple'
end

ActiveSupport.on_load(:after_initialize) do
  unless Issue.included_modules.include?(WebhookFpl::ModelHook)
    Issue.include(WebhookFpl::ModelHook)
  end
  unless Journal.included_modules.include?(WebhookFpl::ModelHook)
    Journal.include(WebhookFpl::ModelHook)
  end
end