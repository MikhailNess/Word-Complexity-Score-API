class ComplexityScoreController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    words = params[:words]
    job_id = SecureRandom.alphanumeric(10)

    job = ComplexityJob.create!(job_id:, words:)
    ComplexityScoreJob.perform_later(job)

    render json: { job_id: job.job_id }, status: :created
  rescue ActiveRecord::RecordInvalid => e
    render json: { error: e.record.errors.full_messages }, status: :unprocessable_entity
  end

  def show
    job = ComplexityJob.find_by!(job_id: params[:job_id])

    if job.pending? || job.in_progress?
      render json: { status: job.status }
    elsif job.completed?
      render json: { status: job.status, result: job.result }
    elsif job.failed?
      render json: { status: job.status, error: job.result&.dig("error") }
    end
  end
end
