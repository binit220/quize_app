class Public::QuizzesController < ApplicationController
  before_action :require_login 

  def index
    @quizzes = Quiz.order(created_at: :desc).page(params[:page]).per(6)
  end

  def show
    @quiz = Quiz.find(params[:id])
    @question_index = (params[:q] || 1).to_i
    @questions = @quiz.questions.order(:id)
    @question = @questions[@question_index - 1]

    if @question.nil?
      redirect_to root_path, alert: "No questions in this quiz."
    else
      @response = current_user.responses
                              .find_or_create_by(quiz: @quiz) do |r|
        r.total_marks = 0
        r.correct_count = 0
        r.wrong_count = 0
      end
      @question_submission = @response.question_submissions
                                      .find_or_initialize_by(question: @question)
    end
  end
end