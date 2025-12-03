class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  helper_method :current_cart
  before_action :configure_permitted_parameters, if: :devise_controller?

  private

  def current_cart
    if session[:cart_id]
      Cart.find_by(id: session[:cart_id]) || create_cart
    else
      create_cart
    end
  end

  def create_cart
    cart = Cart.create
    session[:cart_id] = cart.id
    cart
  end

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: %i[first_name last_name phone])
    devise_parameter_sanitizer.permit(:account_update, keys: %i[first_name last_name phone])
  end
end
