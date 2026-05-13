class Store < ApplicationRecord
  belongs_to :user
  has_many :job_applications, dependent: :destroy
  has_many :applicants, through: :job_applications

  enum :category, { retail: 0, hospitality: 1 }
  enum :subscription_status, { trial: 0, active: 1, inactive: 2 }

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :generate_slug, on: :create

  scope :subscribing, -> { where(subscription_status: [:trial, :active]) }

  def qr_code_svg
    qr = RQRCode::QRCode.new(apply_url)
    qr.as_svg(
      color: "000",
      shape_rendering: "crispEdges",
      module_size: 4,
      standalone: true,
      use_path: true
    )
  end

  def apply_url
    Rails.application.routes.url_helpers.apply_to_store_url(store_slug: slug, host: ENV.fetch("APP_HOST", "localhost:3000"))
  end

  private

  def generate_slug
    self.slug ||= name&.parameterize
  end
end
