class ComplexityJob < ApplicationRecord
  validates :job_id, presence: true, uniqueness: true
  validates :words, presence: true

  enum :status, %w[pending in_progress completed failed].index_by(&:itself), default: :pending, validate: true
end
