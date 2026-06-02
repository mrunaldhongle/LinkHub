class CreateLinks < ActiveRecord::Migration[8.1]
  def change
    create_table :links do |t|
      t.references :user, null: false, foreign_key: true
      t.string  :title,       null: false
      t.string  :url,         null: false
      t.integer :position,    default: 0
      t.boolean :active,      default: true
      t.integer :click_count, default: 0
      t.string  :icon
      t.string  :bg_color,    default: "#ffffff"
      t.string  :text_color,  default: "#000000"

      t.timestamps
    end

    add_index :links, [:user_id, :position]
    add_index :links, :active
  end
end
