module Users
  class RegistrationsController < Devise::RegistrationsController
    protected

    def after_sign_up_path_for(resource)
      dashboard_path
    end

    def after_inactive_sign_up_path_for(resource)
      root_path
    end

    def update_resource(resource, params)
      # Allow updating without current_password when not changing password/email
      if params[:password].blank? && params[:password_confirmation].blank? && params[:email] == resource.email
        params.delete(:current_password)
        resource.update_without_password(params)
      else
        resource.update_with_password(params)
      end
    end
  end
end
