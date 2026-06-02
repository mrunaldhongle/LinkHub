# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_02_120717) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "link_clicks", force: :cascade do |t|
    t.datetime "clicked_at", default: -> { "CURRENT_TIMESTAMP" }
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.integer "link_id", null: false
    t.string "referrer"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.index ["clicked_at"], name: "index_link_clicks_on_clicked_at"
    t.index ["link_id", "clicked_at"], name: "index_link_clicks_on_link_id_and_clicked_at"
    t.index ["link_id"], name: "index_link_clicks_on_link_id"
  end

  create_table "links", force: :cascade do |t|
    t.boolean "active", default: true
    t.string "bg_color", default: "#ffffff"
    t.integer "click_count", default: 0
    t.datetime "created_at", null: false
    t.string "icon"
    t.integer "position", default: 0
    t.string "text_color", default: "#000000"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.string "url", null: false
    t.integer "user_id", null: false
    t.index ["active"], name: "index_links_on_active"
    t.index ["user_id", "position"], name: "index_links_on_user_id_and_position"
    t.index ["user_id"], name: "index_links_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false
    t.string "banner_color", default: "#6366f1"
    t.text "bio"
    t.datetime "created_at", null: false
    t.datetime "current_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "display_name"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "github_url"
    t.string "instagram_url"
    t.datetime "last_sign_in_at"
    t.string "last_sign_in_ip"
    t.string "linkedin_url"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.integer "sign_in_count", default: 0, null: false
    t.string "theme", default: "light"
    t.string "tiktok_url"
    t.string "twitter_url"
    t.datetime "updated_at", null: false
    t.string "username", default: "", null: false
    t.string "youtube_url"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "link_clicks", "links"
  add_foreign_key "links", "users"
end
