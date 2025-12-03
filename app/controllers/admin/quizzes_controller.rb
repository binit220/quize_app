class Admin::QuizzesController < ApplicationController
  before_action :require_admin
  before_action :set_quiz, only: [:show, :edit, :update, :destroy]

  def index
    @quizzes = current_user.admin? ? Quiz.all.order(created_at: :desc) : current_user.quizzes.order(created_at: :desc)
  end

  def show
  end

  def new
    @quiz = Quiz.new
  end

  def create
    @quiz = current_user.quizzes.build(quiz_params)
    if @quiz.save
      redirect_to new_admin_quiz_question_path(@quiz), notice: "Quiz created. Now add questions."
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
    @quiz = Quiz.find(params[:id])
  end

  def quiz_params
    params.require(:quiz).permit(:title, :description)
  end

  def require_admin
    unless current_user.admin?
      redirect_to root_path, alert: "You are not authorized to access this page."
    end
  end
end
