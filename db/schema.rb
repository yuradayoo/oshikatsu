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

ActiveRecord::Schema[8.0].define(version: 2025_07_07_085659) do
  create_table "comments", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "support_log_id", null: false
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["support_log_id"], name: "index_comments_on_support_log_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "groups", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "position"
  end

  create_table "likes", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "support_log_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["support_log_id"], name: "index_likes_on_support_log_id"
    t.index ["user_id"], name: "index_likes_on_user_id"
  end

  create_table "oshis", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.integer "group_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["user_id"], name: "index_oshis_on_user_id"
  end

  create_table "posts", force: :cascade do |t|
    t.text "content"
    t.integer "user_id"
    t.integer "oshi_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "published"
  end

  create_table "support_logs", force: :cascade do |t|
    t.text "content"
    t.date "date"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "title"
    t.integer "group_id", null: false
    t.string "oshi_name"
    t.index ["group_id"], name: "index_support_logs_on_group_id"
    t.index ["user_id"], name: "index_support_logs_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "email"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "role"
  end

  add_foreign_key "comments", "support_logs"
  add_foreign_key "comments", "users"
  add_foreign_key "likes", "support_logs"
  add_foreign_key "likes", "users"
  add_foreign_key "oshis", "users"
  add_foreign_key "support_logs", "groups"
  add_foreign_key "support_logs", "users"
end
