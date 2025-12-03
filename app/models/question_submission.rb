class QuestionSubmission < ApplicationRecord
  belongs_to :question
  belongs_to :option, optional: true
  belongs_to :response

  validate :presence_of_answer

  private

  def presence_of_answer
    if question.mcq? || question.true_false?
      errors.add(:option, "must be present") if option.blank?
    elsif question.text?
      errors.add(:text_answer, "must be present") if text_answer.blank?
    end
  end
end
