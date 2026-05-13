Rails.application.routes.draw do
  devise_for :users, path: "", path_names: {
    sign_in: "login",
    sign_out: "logout"
  }

  get "up" => "rails/health#show", as: :rails_health_check

  root "pages#home"

  # Public applicant flow
  get "apply", to: "public_applications#new", as: :apply
  get "apply/:store_slug", to: "public_applications#new", as: :apply_to_store
  post "apply", to: "public_applications#create"
  get "apply/confirmation/:claim_token", to: "public_applications#confirmation", as: :application_confirmation

  # Backward-compatible owner shortcut. Canonical owner routes live under /store_portal.
  get "applicants", to: redirect("/store_portal/applicants")

  # Public store listing (owners are redirected to their portal by the controller)
  resources :stores, only: [:index], controller: "public_stores"

  # Store owner portal
  namespace :store_portal do
    root "applications#index"

    resources :applications, path: "applicants", only: [:index, :show] do
      member do
        patch :update_status
      end
    end

    resources :stores, only: [:index, :edit, :update] do
      member do
        get :qr_code
      end
    end
  end

  # Super admin
  namespace :super_admin do
    root "dashboard#index"
  end
end
