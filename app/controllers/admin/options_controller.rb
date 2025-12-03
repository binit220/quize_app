class Admin::OptionsController < ApplicationController
  before_action :require_admin
  before_action :set_quiz
  before_action :set_question
  before_action :set_option, only: [:edit, :update, :destroy]

  def new
    @option = @question.options.build
  end

  def create
    @option = @question.options.build(option_params)
    if @option.save
      redirect_to admin_quiz_path(@quiz), notice: "Option added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @option.update(option_params)
      redirect_to admin_quiz_path(@quiz), notice: "Option updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @option.destroy
    redirect_to admin_quiz_path(@quiz), notice: "Option deleted."
  end

  private

  def set_quiz
    @quiz = current_user.quizzes.find(params[:quiz_id])
  end

  def set_question
    @question = @quiz.questions.find(params[:question_id])
  end

  def set_option
    @option = @question.options.find(params[:id])
  end

  def option_params
    params.require(:option).permit(:option_text, :is_correct)
  end

  def require_admin
    redirect_to root_path, alert: "Not authorized" unless current_user&.admin?
  end
end