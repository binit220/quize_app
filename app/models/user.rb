class User < ApplicationRecord
  has_secure_password
  has_many :quizzes, dependent: :destroy
  has_many :responses, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 6 }
  validates :role, presence: true, inclusion: { in: %w[admin user] }

  enum role: { admin: 0, user: 1 }
end
