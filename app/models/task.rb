class Task < ApplicationRecord
  belongs_to :user

  STATUSES = %w[pending done in_progress].freeze

  validates :title, presence: true
  validates :status, inclusion: { in: STATUSES }

  scope :pending, -> { where(status: 'pending') }
  scope :done, -> { where(status: 'done') }
end
