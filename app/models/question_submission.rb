class QuestionSubmission < ApplicationRecord
  belongs_to :question
  belongs_to :option
end
