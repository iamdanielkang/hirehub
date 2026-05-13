class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  private

  def after_sign_in_path_for(resource)
    return store_portal_root_path if resource.store_owner?
    return super_admin_root_path if resource.super_admin?

    root_path
  end
end
