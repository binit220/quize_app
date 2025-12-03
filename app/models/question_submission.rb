class QuestionSubmission < ApplicationRecord
  belongs_to :question
  belongs_to :option, optional: true
  belongs_to :response

  validate :presence_of_answer

  private

  def presence_of_answer
    if (question.text? || question.true_false?) && option.blank?
      errors.add(:option, "must be present")
    elsif question.mcq? && text_answer.blank?
      errors.add(:text_answer, "must be present")
    end
  end
end
