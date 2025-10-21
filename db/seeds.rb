WORDS_TO_ANALYZE = %w[happy joyful sad angry beautiful].freeze

job = ComplexityJob.create!(
  job_id: "test_#{SecureRandom.hex(5)}",
  words: WORDS_TO_ANALYZE
)

ComplexityScoreJob.perform_later(job)

puts "Job ID: #{job.job_id}"
puts "Words to analyze: #{WORDS_TO_ANALYZE.join(', ')}"
