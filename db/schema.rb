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

ActiveRecord::Schema[8.0].define(version: 2025_08_08_095505) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "components", force: :cascade do |t|
    t.string "name"
    t.string "component_type"
    t.boolean "global", default: false
    t.json "content", default: {"html_content" => "", "css_content" => "", "js_content" => ""}
    t.json "editable_fields", default: {}
    t.json "field_types", default: {}
    t.json "template_patterns", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "themes", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.string "image_url"
    t.json "pages", default: {"Home" => {"theme_page_id" => 1754567241, "slug" => "home", "package_type" => "Bespoke", "position" => "1", "components" => []}, "About Us" => {"theme_page_id" => 1754567242, "slug" => "about-us", "package_type" => "Bespoke", "position" => "2", "components" => []}, "Services" => {"theme_page_id" => 1754567243, "slug" => "services", "package_type" => "Bespoke", "position" => "3", "components" => []}, "Contact Us" => {"theme_page_id" => 1754567244, "slug" => "contact-us", "package_type" => "Bespoke", "position" => "4", "components" => []}}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "role", default: 1, null: false
    t.string "first_name"
    t.string "last_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "websites", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "theme_id", null: false
    t.string "domain_name"
    t.string "name"
    t.text "description"
    t.json "pages"
    t.json "customisations"
    t.json "services"
    t.json "blogs"
    t.json "products"
    t.boolean "published"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["theme_id"], name: "index_websites_on_theme_id"
    t.index ["user_id"], name: "index_websites_on_user_id"
  end

  add_foreign_key "websites", "themes"
  add_foreign_key "websites", "users"
end
