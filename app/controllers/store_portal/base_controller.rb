module StorePortal
  class BaseController < ApplicationController
    before_action :authenticate_user!
    before_action :require_store_owner!

    layout "store_portal"

    private

    def require_store_owner!
      redirect_to root_path, alert: "Store owner login required" unless current_user.store_owner?
    end

    def current_stores
      @current_stores ||= current_user.stores.order(:name)
    end
    helper_method :current_stores

    def current_store
      @current_store ||= current_stores.first
    end
    helper_method :current_store
  end
end
