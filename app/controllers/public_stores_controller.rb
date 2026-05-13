class PublicStoresController < ApplicationController
  def index
    if user_signed_in?
      return redirect_to store_portal_stores_path
    end

    @stores = Store.subscribing.order(:name)
    @stores = @stores.where(category: params[:category]) if params[:category].present?
  end
end
