# db/seeds.rb

puts "Cleaning existing data..."
QuestionSubmission.delete_all
Response.delete_all
Option.delete_all
Question.delete_all
Quiz.delete_all
User.delete_all

puts "Creating users..."
admin = User.create!(
  email: "admin@example.com",
  password: "password",
  role: :admin
)

user  = User.create!(
  email: "user@example.com",
  password: "password",
  role: :regular
)

puts "Creating quizzes..."
quiz = admin.quizzes.create!(
  title: "Ruby Basics Quiz",
  description: "Test your basic Ruby knowledge."
)

puts "Creating questions and options..."
q1 = quiz.questions.create!(
  title: "Ruby file extension is?",
  question_type: :mcq
)
q1.options.create!(option_text: ".rb",    is_correct: true)
q1.options.create!(option_text: ".py",    is_correct: false)
q1.options.create!(option_text: ".java",  is_correct: false)

q2 = quiz.questions.create!(
  title: "Ruby is an interpreted language.",
  question_type: :true_false
)
q2.options.create!(option_text: "True",  is_correct: true)
q2.options.create!(option_text: "False", is_correct: false)

q3 = quiz.questions.create!(
  title: "Name any Ruby web framework.",
  question_type: :text
)

puts "Creating a sample response/submission for user..."
response = Response.create!(
  user: user,
  quiz: quiz,
  total_marks: 0,
  correct_count: 0,
  wrong_count: 0
)

# user answers:
QuestionSubmission.create!(
  response: response,
  question: q1,
  option: q1.options.find_by(is_correct: true)
)

QuestionSubmission.create!(
  response: response,
  question: q2,
  option: q2.options.find_by(is_correct: true)
)

QuestionSubmission.create!(
  response: response,
  question: q3,
  text_answer: "Rails"
)

response.calculate_marks

puts "Seeding done."# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
