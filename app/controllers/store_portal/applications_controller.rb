module StorePortal
  class ApplicationsController < BaseController
    before_action :set_application, only: [:show, :update_status]

    def index
      @store = current_store
      return redirect_to root_path, alert: "No stores found" unless @store

      @applications = owner_applications
        .includes(:applicant, :store)
        .order(created_at: :desc)

      if params[:status].present?
        return redirect_to store_portal_applications_path, alert: "Unknown application status" unless valid_status_param?

        @applications = @applications.where(status: params[:status])
      end
    end

    def show
    end

    def update_status
      return redirect_to store_portal_application_path(@application), alert: "Unknown application status" unless valid_status_param?

      @application.update!(
        status: params[:status],
        reviewed_at: Time.current,
        notes: params[:notes].presence || @application.notes
      )

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to store_portal_application_path(@application) }
      end
    end

    private

    def set_application
      @application = owner_applications.includes(:applicant, :store).find(params[:id])
    end

    def owner_applications
      JobApplication.where(store_id: current_stores.select(:id))
    end

    def valid_status_param?
      JobApplication.statuses.key?(params[:status])
    end
  end
end
