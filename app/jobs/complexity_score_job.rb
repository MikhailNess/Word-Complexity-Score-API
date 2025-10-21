class ComplexityScoreJob < ApplicationJob
  queue_as :default

  def perform(job)
    job.in_progress!
    results = ComplexityCalculator.call(job.words)
    job.update!(status: :completed, result: results)
  end
end
