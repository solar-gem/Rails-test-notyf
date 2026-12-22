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

ActiveRecord::Schema[8.1].define(version: 2026_12_21_102228) do
  create_table "cities", force: :cascade do |t|
    t.string "name"
    t.string "country_code"
    t.string "area_code"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "device_batch_tasks", force: :cascade do |t|
    t.string "name", limit: 40, null: false
    t.text "description"
    t.string "task_type", limit: 30, null: false
    t.string "status", limit: 20, default: "pending", null: false
    t.integer "total_count", default: 0, null: false
    t.integer "completed_count", default: 0, null: false
    t.integer "user_id", null: false
    t.string "ip_user", limit: 45
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["status"], name: "index_device_batch_tasks_on_status"
    t.index ["user_id"], name: "index_device_batch_tasks_on_user_id"
  end

  create_table "device_models", force: :cascade do |t|
    t.string "name", limit: 60, null: false
    t.string "vendor", limit: 40
    t.integer "device_type_id", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_type_id"], name: "index_device_models_on_device_type_id"
    t.index ["name"], name: "index_device_models_on_name", unique: true
  end

  create_table "device_ports", force: :cascade do |t|
    t.integer "device_id", null: false
    t.string "lineid", limit: 20
    t.string "number", limit: 20
    t.string "extra"
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_id"], name: "index_device_ports_on_device_id"
  end

  create_table "device_protocols", force: :cascade do |t|
    t.string "name", limit: 30, null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_device_protocols_on_name", unique: true
  end

  create_table "device_settings", force: :cascade do |t|
    t.integer "device_id", null: false
    t.string "host", limit: 255, null: false
    t.string "username", limit: 30, null: false
    t.string "password", limit: 500, null: false
    t.integer "proxy_profile_id"
    t.string "log_path", limit: 500
    t.string "output_log_path", limit: 500
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_id"], name: "index_device_settings_on_device_id_unique", unique: true
    t.index ["proxy_profile_id"], name: "index_device_settings_on_proxy_profile_id"
  end

  create_table "device_task_contexts", force: :cascade do |t|
    t.integer "device_task_id", null: false
    t.integer "subscriber_id"
    t.string "str_number", limit: 20
    t.integer "device_port_id"
    t.string "str_device_port", limit: 40
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_port_id"], name: "index_device_task_contexts_on_device_port_id"
    t.index ["device_task_id"], name: "index_device_task_contexts_on_device_task_id_unique", unique: true
    t.index ["subscriber_id"], name: "index_device_task_contexts_on_subscriber_id"
  end

  create_table "device_task_results", force: :cascade do |t|
    t.integer "device_task_id", null: false
    t.boolean "status"
    t.boolean "mark"
    t.json "parsing"
    t.text "error"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_task_id"], name: "index_device_task_results_on_device_task_id_unique", unique: true
  end

  create_table "device_tasks", force: :cascade do |t|
    t.integer "device_id", null: false
    t.string "task_type", limit: 30, null: false
    t.json "payload", default: {}
    t.string "status", limit: 20, default: "pending", null: false
    t.integer "user_id", null: false
    t.string "ip_user", limit: 45
    t.integer "device_batch_task_id"
    t.datetime "started_at"
    t.datetime "finished_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["device_batch_task_id"], name: "index_device_tasks_on_device_batch_task_id"
    t.index ["device_id"], name: "index_device_tasks_on_device"
    t.index ["status"], name: "index_device_tasks_on_status"
    t.index ["user_id"], name: "index_device_tasks_on_user_id"
  end

  create_table "device_types", force: :cascade do |t|
    t.string "name", limit: 30, null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_device_types_on_name", unique: true
  end

  create_table "devices", force: :cascade do |t|
    t.integer "device_type_id", null: false
    t.integer "device_model_id"
    t.integer "device_protocol_id"
    t.string "name", limit: 40
    t.string "identifier", limit: 40
    t.text "description"
    t.integer "city_id"
    t.integer "station_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["city_id"], name: "index_devices_on_city_id"
    t.index ["device_model_id"], name: "index_devices_on_device_model_id"
    t.index ["device_protocol_id"], name: "index_devices_on_device_protocol_id"
    t.index ["device_type_id"], name: "index_devices_on_device_type_id"
    t.index ["identifier"], name: "index_devices_on_identifier", unique: true
    t.index ["station_id"], name: "index_devices_on_station_id"
  end

  create_table "proxy_profiles", force: :cascade do |t|
    t.string "name", limit: 40, null: false
    t.string "proxy_type", limit: 30, null: false
    t.string "host", limit: 255, null: false
    t.integer "port", null: false
    t.string "username", limit: 100
    t.string "password", limit: 500
    t.text "private_key"
    t.string "private_key_passphrase", limit: 500
    t.json "extra_config", default: {}
    t.integer "timeout", default: 10
    t.integer "retries", default: 3
    t.boolean "enabled", default: true, null: false
    t.datetime "last_checked_at"
    t.string "last_check_status", limit: 20
    t.text "last_check_error"
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["host", "port"], name: "index_proxy_profiles_on_host_and_port", unique: true
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "stations", force: :cascade do |t|
    t.string "name"
    t.string "identifier"
    t.text "description"
    t.integer "city_id", null: false
    t.string "equipment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["city_id"], name: "index_stations_on_city_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "admin", default: false, null: false
    t.string "description"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "device_batch_tasks", "users"
  add_foreign_key "device_models", "device_types"
  add_foreign_key "device_ports", "devices"
  add_foreign_key "device_settings", "devices"
  add_foreign_key "device_settings", "proxy_profiles"
  add_foreign_key "device_task_contexts", "device_ports"
  add_foreign_key "device_task_contexts", "device_tasks"
  add_foreign_key "device_task_results", "device_tasks"
  add_foreign_key "device_tasks", "device_batch_tasks"
  add_foreign_key "device_tasks", "devices"
  add_foreign_key "device_tasks", "users"
  add_foreign_key "devices", "cities"
  add_foreign_key "devices", "device_models"
  add_foreign_key "devices", "device_protocols"
  add_foreign_key "devices", "device_types"
  add_foreign_key "devices", "stations"
  add_foreign_key "sessions", "users"
  add_foreign_key "stations", "cities"
end
