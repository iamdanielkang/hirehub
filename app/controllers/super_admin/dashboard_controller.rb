module SuperAdmin
  class DashboardController < BaseController
    def index
      @stores = Store.includes(:user).order(created_at: :desc)
      @recent_applications = JobApplication.includes(:applicant, :store).order(created_at: :desc).limit(20)
      @stats = {
        total_stores: Store.count,
        active_stores: Store.subscribing.count,
        total_applicants: Applicant.count,
        total_applications: JobApplication.count
      }
    end
  end
end
