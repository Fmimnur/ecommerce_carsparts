class AccountsController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = current_user
    @address = current_user.address
    @orders = current_user.orders.order(created_at: :desc)
  end
end
