class CreateQuestionSubmissions < ActiveRecord::Migration[7.1]
  def change
    create_table :question_submissions do |t|
      t.references :question, null: false, foreign_key: true
      t.references :option, null: false, foreign_key: true
      t.text :text_answer

      t.timestamps
    end
  end
end
