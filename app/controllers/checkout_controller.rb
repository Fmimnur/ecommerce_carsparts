class CheckoutController < ApplicationController
  before_action :authenticate_user!
  before_action :require_cart_items, only: [:show, :create]
#class CheckoutController < ApplicationController
#before_action :authenticate_user!
#before_action :require_cart_items

  def show
    @cart = current_cart
    @address = current_user.address || current_user.build_address
    @provinces = Province.order(:name)
  end

  def create
    @cart = current_cart
    @provinces = Province.order(:name)

    # Save or update address
    if current_user.address
      @address = current_user.address
      @address.update(address_params)
    else
      @address = current_user.build_address(address_params)
      @address.save
    end

    render :show and return unless @address.valid?

    # Calculate taxes
    province = @address.province
    subtotal = @cart.total
    gst = province.gst.positive? ? (subtotal * province.gst / 100) : 0
    pst = province.pst.positive? ? (subtotal * province.pst / 100) : 0
    hst = province.hst.positive? ? (subtotal * province.hst / 100) : 0
    total = subtotal + gst + pst + hst

    # Create order
    @order = current_user.orders.build(
      status: 'pending',
      subtotal: subtotal,
      gst: gst,
      pst: pst,
      hst: hst,
      total: total
    )

    # Add order items
    @cart.cart_items.each do |item|
      @order.order_items.build(
        product: item.product,
        quantity: item.quantity,
        price: item.product.current_price
      )
    end

    if @order.save
      OrderMailer.confirmation(@order).deliver_later
      # Clear cart
      @cart.cart_items.destroy_all
      redirect_to checkout_success_path, notice: 'Order placed successfully!'
    else
      render :show
    end
  end

  def success
    @order = current_user.orders.last
  end

  private

  def address_params
    params.expect(address: %i[street city province_id postal_code])
  end

  def require_cart_items
    return unless current_cart.cart_items.empty?

    redirect_to cart_path, alert: 'Your cart is empty.'
  end
end
