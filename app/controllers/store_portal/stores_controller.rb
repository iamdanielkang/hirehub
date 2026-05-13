module StorePortal
  class StoresController < BaseController
    before_action :set_store, except: :index

    def index
      if current_store
        redirect_to edit_store_portal_store_path(current_store)
      else
        redirect_to store_portal_root_path, alert: "No store found"
      end
    end

    def edit
    end

    def update
      if @store.update(store_params)
        redirect_to edit_store_portal_store_path(@store), notice: "Store updated"
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def qr_code
      @svg = @store.qr_code_svg
    end

    private

    def set_store
      @store = current_stores.find(params[:id])
    end

    def store_params
      params.require(:store).permit(:name, :description, :address, :suburb, :state, :postcode, :category)
    end
  end
end
