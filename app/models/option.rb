class Option < ApplicationRecord
  belongs_to :question
  has_many :question_submissions, dependent: :destroy

  validates :option_text, presence: true
  validates :is_correct, presence: true, inclusion: { in: [true, false] }

  enum is_correct: { correct: 0, incorrect: 1 }
end
