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

ActiveRecord::Schema[8.1].define(version: 2025_12_16_133958) do
  create_table "addresses", force: :cascade do |t|
    t.string "city"
    t.string "company_name"
    t.string "contact_name"
    t.string "contact_phone"
    t.string "country_alpha2"
    t.datetime "created_at", null: false
    t.string "email"
    t.string "line_1"
    t.string "line_2"
    t.string "nickname"
    t.string "postal_code"
    t.string "state"
    t.datetime "updated_at", null: false
  end

  create_table "api_tokens", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.string "token"
    t.datetime "updated_at", null: false
  end

  create_table "courier_rates", force: :cascade do |t|
    t.string "courier_name"
    t.datetime "created_at", null: false
    t.string "currency"
    t.integer "max_delivery_time"
    t.integer "min_delivery_time"
    t.integer "rate_snapshot_id", null: false
    t.string "service_name"
    t.decimal "total_charge", precision: 10, scale: 2
    t.datetime "updated_at", null: false
    t.index ["rate_snapshot_id"], name: "index_courier_rates_on_rate_snapshot_id"
  end

  create_table "rate_snapshots", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "scenario_name"
    t.datetime "updated_at", null: false
  end

  create_table "scenarios", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "destination_address_id", null: false
    t.string "name"
    t.integer "origin_address_id", null: false
    t.datetime "updated_at", null: false
    t.index ["destination_address_id"], name: "index_scenarios_on_destination_address_id"
    t.index ["origin_address_id"], name: "index_scenarios_on_origin_address_id"
  end

  add_foreign_key "courier_rates", "rate_snapshots"
  add_foreign_key "scenarios", "addresses", column: "destination_address_id"
  add_foreign_key "scenarios", "addresses", column: "origin_address_id"
end
