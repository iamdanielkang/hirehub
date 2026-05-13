class JobApplication < ApplicationRecord
  self.table_name = "applications"

  belongs_to :applicant
  belongs_to :store

  enum :status, { received: 0, reviewed: 1, shortlisted: 2, rejected: 3 }

  validates :applicant_id, uniqueness: { scope: :store_id }

  scope :for_store, ->(store) { where(store: store) }
  scope :received_applications, -> { where(status: :received) }
  scope :shortlisted_applications, -> { where(status: :shortlisted) }
  scope :reviewed_applications, -> { where(status: :reviewed) }
  scope :rejected_applications, -> { where(status: :rejected) }

  def mark_reviewed!
    update!(status: :reviewed, reviewed_at: Time.current)
  end
end
