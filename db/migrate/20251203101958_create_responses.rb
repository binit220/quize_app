class CreateResponses < ActiveRecord::Migration[7.1]
  def change
    create_table :responses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :quiz, null: false, foreign_key: true
      t.integer :total_marks
      t.integer :correct_count
      t.integer :wrong_count

      t.timestamps
    end
  end
end
