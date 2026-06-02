class CreateLinkClicks < ActiveRecord::Migration[8.1]
  def change
    create_table :link_clicks do |t|
      t.references :link, null: false, foreign_key: true
      t.string   :ip_address
      t.string   :user_agent
      t.string   :referrer
      t.datetime :clicked_at, default: -> { "CURRENT_TIMESTAMP" }

      t.timestamps
    end

    add_index :link_clicks, :clicked_at
    add_index :link_clicks, [:link_id, :clicked_at]
  end
end
