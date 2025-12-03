class ProductsController < ApplicationController
  def index
    @categories = Category.all
    @q = Product.ransack(params[:q])
    @products = @q.result(distinct: true).includes(:category)

    case params[:filter]
    when 'on_sale'
      @products = @products.where(on_sale: true)
    when 'new'
      @products = @products.where(created_at: 7.days.ago..)
    when 'recently_updated'
      @products = @products.where(updated_at: 7.days.ago..).order(updated_at: :desc)
    end

    @products = @products.page(params[:page]).per(9)
  end

  def show
    @product = Product.find(params[:id])
  end
end
