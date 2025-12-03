ActiveAdmin.register Order do
  permit_params :status

  index do
    selectable_column
    id_column
    column :user
    column :status
    column :subtotal
    column :total
    column :created_at
    actions
  end

  filter :user
  filter :status, as: :select, collection: %w[pending paid shipped]
  filter :created_at

  show do
    attributes_table do
      row :id
      row :user
      row :status
      row :subtotal
      row :gst
      row :pst
      row :hst
      row :total
      row :created_at
    end

    panel 'Order Items' do
      table_for order.order_items do
        column :product
        column :quantity
        column :price
        column 'Subtotal' do |item|
          number_to_currency(item.subtotal)
        end
      end
    end
  end

  form do |f|
    f.inputs do
      f.input :status, as: :select, collection: %w[pending paid shipped]
    end
    f.actions
  end
end
