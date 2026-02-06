class CreateProfessors < ActiveRecord::Migration[8.1]
  def change
    create_table :professors do |t|
      t.string :name, null: false
      t.string :department

      t.timestamps
    end
  end
end
