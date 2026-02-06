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

ActiveRecord::Schema[8.1].define(version: 2026_02_05_222314) do
  create_table "course_reviews", force: :cascade do |t|
    t.text "comment", null: false
    t.integer "course_id", null: false
    t.datetime "created_at", null: false
    t.integer "rating", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["course_id"], name: "index_course_reviews_on_course_id"
    t.index ["user_id"], name: "index_course_reviews_on_user_id"
  end

  create_table "courses", force: :cascade do |t|
    t.string "code", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "professor_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["code"], name: "index_courses_on_code", unique: true
    t.index ["professor_id"], name: "index_courses_on_professor_id"
  end

  create_table "professors", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "department"
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "schedule_items", force: :cascade do |t|
    t.integer "course_id", null: false
    t.datetime "created_at", null: false
    t.integer "schedule_id", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_schedule_items_on_course_id"
    t.index ["schedule_id", "course_id"], name: "index_schedule_items_on_schedule_id_and_course_id", unique: true
    t.index ["schedule_id"], name: "index_schedule_items_on_schedule_id"
  end

  create_table "schedule_reviews", force: :cascade do |t|
    t.text "comment", null: false
    t.datetime "created_at", null: false
    t.integer "rating", null: false
    t.integer "schedule_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["schedule_id"], name: "index_schedule_reviews_on_schedule_id"
    t.index ["user_id"], name: "index_schedule_reviews_on_user_id"
  end

  create_table "schedules", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_schedules_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "course_reviews", "courses"
  add_foreign_key "course_reviews", "users"
  add_foreign_key "courses", "professors"
  add_foreign_key "schedule_items", "courses"
  add_foreign_key "schedule_items", "schedules"
  add_foreign_key "schedule_reviews", "schedules"
  add_foreign_key "schedule_reviews", "users"
  add_foreign_key "schedules", "users"
end
