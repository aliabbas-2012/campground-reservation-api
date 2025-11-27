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

ActiveRecord::Schema[7.1].define(version: 2025_11_25_000002) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "categories", force: :cascade do |t|
    t.bigint "parent_id"
    t.string "name", null: false
    t.text "description"
    t.boolean "is_active", default: true, null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_id"], name: "index_categories_on_parent_id"
  end

  create_table "group_booking_reservations", force: :cascade do |t|
    t.bigint "group_booking_id", null: false
    t.bigint "reservation_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["group_booking_id", "reservation_id"], name: "index_gbr_on_group_booking_and_reservation", unique: true
    t.index ["group_booking_id"], name: "index_group_booking_reservations_on_group_booking_id"
    t.index ["reservation_id"], name: "index_group_booking_reservations_on_reservation_id"
  end

  create_table "group_bookings", force: :cascade do |t|
    t.string "group_name", null: false
    t.bigint "user_id", null: false
    t.string "contact_name", null: false
    t.string "contact_email", null: false
    t.string "contact_phone"
    t.integer "total_sites", default: 1, null: false
    t.integer "total_guests", default: 1, null: false
    t.date "check_in_date", null: false
    t.date "check_out_date", null: false
    t.integer "number_of_nights", null: false
    t.decimal "total_amount", precision: 12, scale: 2, default: "0.0", null: false
    t.string "status", default: "pending", null: false
    t.text "special_requests"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["check_in_date"], name: "index_group_bookings_on_check_in_date"
    t.index ["status"], name: "index_group_bookings_on_status"
    t.index ["user_id"], name: "index_group_bookings_on_user_id"
  end

  create_table "jwt_denylist", force: :cascade do |t|
    t.string "jti", null: false
    t.datetime "exp", null: false
    t.index ["jti"], name: "index_jwt_denylist_on_jti"
  end

  create_table "products", force: :cascade do |t|
    t.bigint "category_id", null: false
    t.string "name", null: false
    t.string "sku", null: false
    t.string "barcode"
    t.text "description"
    t.string "image_url"
    t.decimal "price_per_night", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "tax_rate", precision: 5, scale: 2, default: "0.0"
    t.integer "max_guests", default: 4
    t.boolean "is_active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["barcode"], name: "index_products_on_barcode", unique: true
    t.index ["category_id"], name: "index_products_on_category_id"
    t.index ["sku"], name: "index_products_on_sku", unique: true
  end

  create_table "reservations", force: :cascade do |t|
    t.string "reservation_number", null: false
    t.bigint "product_id", null: false
    t.bigint "user_id", null: false
    t.string "guest_name", null: false
    t.string "email", null: false
    t.string "phone"
    t.integer "number_of_guests", default: 1, null: false
    t.date "check_in_date", null: false
    t.date "check_out_date", null: false
    t.integer "number_of_nights", null: false
    t.decimal "price_per_night", precision: 10, scale: 2, null: false
    t.decimal "subtotal", precision: 12, scale: 2, default: "0.0", null: false
    t.decimal "tax_total", precision: 12, scale: 2, default: "0.0", null: false
    t.decimal "total_amount", precision: 12, scale: 2, default: "0.0", null: false
    t.string "status", default: "pending", null: false
    t.text "special_requests"
    t.datetime "confirmed_at"
    t.datetime "checked_in_at"
    t.datetime "checked_out_at"
    t.string "payment_method"
    t.datetime "paid_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["check_in_date"], name: "index_reservations_on_check_in_date"
    t.index ["check_out_date"], name: "index_reservations_on_check_out_date"
    t.index ["product_id"], name: "index_reservations_on_product_id"
    t.index ["reservation_number"], name: "index_reservations_on_reservation_number", unique: true
    t.index ["status"], name: "index_reservations_on_status"
    t.index ["user_id"], name: "index_reservations_on_user_id"
  end

  create_table "roles", force: :cascade do |t|
    t.string "name", null: false
    t.jsonb "permissions", default: {}, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_roles_on_name", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.bigint "role_id", null: false
    t.string "email", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "status", default: "active", null: false
    t.datetime "last_login_at"
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.uuid "jti", default: -> { "gen_random_uuid()" }, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["role_id"], name: "index_users_on_role_id"
  end

  add_foreign_key "categories", "categories", column: "parent_id"
  add_foreign_key "group_booking_reservations", "group_bookings"
  add_foreign_key "group_booking_reservations", "reservations"
  add_foreign_key "group_bookings", "users"
  add_foreign_key "products", "categories"
  add_foreign_key "reservations", "products"
  add_foreign_key "reservations", "users"
  add_foreign_key "users", "roles"
end
