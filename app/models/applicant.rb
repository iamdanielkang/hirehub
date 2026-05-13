class Applicant < ApplicationRecord
  has_many :job_applications, dependent: :destroy
  has_many :stores, through: :job_applications
  has_one_attached :video

  enum :availability, { full_time: 0, part_time: 1, casual: 2, flexible: 3 }

  validates :first_name, :last_name, :email, presence: true
  validates :email, format: { with: /\A[^@\s]+@[^@\s]+\.[^@\s]+\z/, message: "must be a valid email address" }
  validates :email, uniqueness: true
  validates :claim_token, presence: true, uniqueness: true

  before_validation :generate_claim_token, on: :create

  def full_name
    "#{first_name} #{last_name}"
  end

  private

  def generate_claim_token
    self.claim_token ||= SecureRandom.alphanumeric(8).downcase
  end
end
