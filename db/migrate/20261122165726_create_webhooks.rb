class CreateWebhooks < ActiveRecord::Migration[7.2]
  def change
    create_table :fpl_webhooks do |t|
      t.integer :project_id
      t.string :name
      t.string :url
      t.boolean :active
    end

    add_index "fpl_webhooks", ["project_id"], :name => "fpl_webhooks_project_id"
  end
end
