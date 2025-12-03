class Admin::QuestionsController < ApplicationController
  before_action :require_admin
  before_action :set_quiz
  before_action :set_question, only: [:show, :edit, :update, :destroy]

  def new
    @question = @quiz.questions.build
  end

  def create  
    @question = @quiz.questions.build(question_params)
    if @question.save
      redirect_to new_admin_quiz_question_option_path(@quiz, @question), notice: "Question created. Now add options."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end
  def update
  end
  def destroy
  end

  private

  def set_quiz
    @quiz = Quiz.find(params[:quiz_id])
  end
  def set_question
    @question = @quiz.questions.find(params[:id])
  end

  def question_params
    params.require(:question).permit(:title, :question_type)
  end

  def require_admin
    unless current_user.admin?
      redirect_to root_path, alert: "You are not authorized to access this page."
    end
  end
end
