class MakeOptionIdNullableInQuestionSubmissions < ActiveRecord::Migration[7.1]
  def change
    change_column_null :question_submissions, :option_id, true
  end
end
