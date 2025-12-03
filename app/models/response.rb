class Response < ApplicationRecord
  belongs_to :user
  belongs_to :quiz
  has_many :question_submissions, dependent: :destroy

  validates :total_marks, presence: true
  validates :correct_count, presence: true
  validates :wrong_count, presence: true

  def calculate_marks
    self.correct_count = question_submissions.joins(:option).where(options: { is_correct: true }).count
    self.wrong_count   = question_submissions.joins(:option).where(options: { is_correct: false }).count
    self.total_marks   = correct_count
    save!
  end

  
end
