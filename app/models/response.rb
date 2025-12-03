class Response < ApplicationRecord
  belongs_to :user
  belongs_to :quiz
  has_many :question_submissions, dependent: :destroy

  validates :total_marks, presence: true
  validates :correct_count, presence: true
  validates :wrong_count, presence: true

  def calculate_marks
    score = 0
    question_submissions.each do |question_submission|
      if question_submission.option.is_correct?
        score += 1
      end
    end
    self.total_marks = score
    self.correct_count = question_submissions.where(option: { is_correct: true }).count
    self.wrong_count = question_submissions.where(option: { is_correct: false }).count
    save!
  end

  
end
