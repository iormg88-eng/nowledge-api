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

ActiveRecord::Schema[8.1].define(version: 2026_03_31_000009) do
  create_schema "extensions"

  # These are extensions that must be enabled in order to support this database
  enable_extension "extensions.pg_stat_statements"
  enable_extension "extensions.pgcrypto"
  enable_extension "extensions.uuid-ossp"
  enable_extension "graphql.pg_graphql"
  enable_extension "pg_catalog.plpgsql"
  enable_extension "vault.supabase_vault"

  create_table "public.agris", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.uuid "post_id", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id"
    t.index ["post_id", "user_id"], name: "index_agris_on_post_id_and_user_id", unique: true
    t.index ["post_id"], name: "index_agris_on_post_id"
    t.index ["user_id"], name: "index_agris_on_user_id"
  end

  create_table "public.comments", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.uuid "post_id", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["post_id"], name: "index_comments_on_post_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "public.posts", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "curiosity", null: false
    t.text "findings"
    t.string "status", default: "draft", null: false
    t.string "tags", default: [], array: true
    t.uuid "tenant_id"
    t.text "trial", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["status"], name: "index_posts_on_status"
    t.index ["tags"], name: "index_posts_on_tags", using: :gin
    t.index ["tenant_id"], name: "index_posts_on_tenant_id"
    t.index ["user_id", "status"], name: "index_posts_on_user_id_and_status"
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "public.result_logs", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.uuid "post_id", null: false
    t.datetime "updated_at", null: false
    t.uuid "user_id", null: false
    t.index ["post_id"], name: "index_result_logs_on_post_id"
    t.index ["user_id"], name: "index_result_logs_on_user_id"
  end

  create_table "public.users", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "avatar_url"
    t.string "bio"
    t.datetime "created_at", null: false
    t.string "instagram_url"
    t.string "name", null: false
    t.string "note_url"
    t.string "organization"
    t.string "prefecture"
    t.string "supabase_uid", null: false
    t.uuid "tenant_id"
    t.string "tiktok_url"
    t.datetime "updated_at", null: false
    t.string "x_url"
    t.string "youtube_url"
    t.index ["supabase_uid"], name: "index_users_on_supabase_uid", unique: true
    t.index ["tenant_id"], name: "index_users_on_tenant_id"
  end

  add_foreign_key "public.agris", "public.posts"
  add_foreign_key "public.agris", "public.users"
  add_foreign_key "public.comments", "public.posts"
  add_foreign_key "public.comments", "public.users"
  add_foreign_key "public.posts", "public.users"
  add_foreign_key "public.result_logs", "public.posts"
  add_foreign_key "public.result_logs", "public.users"

end
