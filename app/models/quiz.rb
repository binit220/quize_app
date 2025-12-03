class Quiz < ApplicationRecord
  belongs_to :user
  has_many :questions, dependent: :destroy
  has_many :responses, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true
  validates :user_id, presence: true
end
