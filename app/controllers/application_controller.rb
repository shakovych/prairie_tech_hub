class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters,
                if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(
      :sign_up,
      keys: [
        :first_name,
        :last_name,
        :phone,
        :address,
        :city,
        :postal_code,
        :province_id
      ]
    )

    devise_parameter_sanitizer.permit(
      :account_update,
      keys: [
        :first_name,
        :last_name,
        :phone,
        :address,
        :city,
        :postal_code,
        :province_id
      ]
    )
  end

  def authenticate_admin_user!
    authenticate_user!

    unless current_user&.admin?
      redirect_to root_path,
                  alert: "Unauthorized"
    end
  end
helper_method :authenticate_admin_user!
helper_method :cart_count

def cart_count
  return 0 unless session[:cart]

  session[:cart].values.sum
end
end
