class Public::ResponsesController < ApplicationController
  before_action :require_login
  def create
    @quiz = Quiz.find(params[:quiz_id])
    @response = current_user.responses
                            .find_or_create_by(quiz: @quiz) do |r|
      r.total_marks = 0
      r.correct_count = 0
      r.wrong_count = 0
    end

    question = @quiz.questions.find(question_submission_params[:question_id])
    submission = @response.question_submissions
                          .find_or_initialize_by(question: question)
    submission.assign_attributes(question_submission_params)

    if submission.save
      next_index = params[:next_q].to_i

      if next_index > @quiz.questions.count
        @response.calculate_marks
        redirect_to public_quiz_response_path(@quiz, @response),
                    notice: "Quiz submitted."
      else
        redirect_to public_quiz_path(@quiz, q: next_index)
      end
    else
      # Rebuild variables expected by public/quizzes/show
      @question        = question
      @questions       = @quiz.questions.order(:id)
      @question_index  = @questions.index(@question) + 1
      @question_submission = submission

      render "public/quizzes/show", status: :unprocessable_entity
    end
  end

  def show
    @quiz = Quiz.find(params[:quiz_id])
    @response = current_user.responses.find(params[:id])
  end

  private

  def question_submission_params
    params.require(:question_submission)
          .permit(:question_id, :option_id, :text_answer)
  end
end