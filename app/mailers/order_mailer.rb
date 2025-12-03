class OrderMailer < ApplicationMailer
  def confirmation(order)
    @order = order
    @user = order.user
    mail(to: @user.email, subject: "Order ##{order.id} Confirmation - Prairie Performance Auto Parts")
  end
end