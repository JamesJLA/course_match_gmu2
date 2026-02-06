class CreateCourseReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :course_reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.references :course, null: false, foreign_key: true
      t.integer :rating, null: false
      t.text :comment, null: false

      t.timestamps
    end
  end
end
