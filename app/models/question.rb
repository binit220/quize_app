class Question < ApplicationRecord
  belongs_to :quiz
  has_many :options, dependent: :destroy
  has_many :question_submissions, dependent: :destroy

  validates :title, presence: true
  validates :question_type, presence: true, inclusion: { in: %w[mcq true_false text] }

  enum question_type: { mcq: 0, true_false: 1, text: 2 }
end
