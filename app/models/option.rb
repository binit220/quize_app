class Option < ApplicationRecord
  belongs_to :question
  has_many :question_submissions, dependent: :destroy

  validates :option_text, presence: true

  enum is_correct: { correct: true, incorrect: false }
end
