ActiveAdmin.register User do
  permit_params :first_name, :last_name, :email, :phone

  index do
    selectable_column
    id_column
    column :first_name
    column :last_name
    column :email
    column :phone
    column :created_at
    actions
  end

  filter :first_name
  filter :last_name
  filter :email

  show do
    attributes_table do
      row :id
      row :first_name
      row :last_name
      row :email
      row :phone
      row :created_at
    end

    if user.address
      panel 'Address' do
        attributes_table_for user.address do
          row :street
          row :city
          row :province
          row :postal_code
        end
      end
    end

    panel 'Orders' do
      table_for user.orders.order(created_at: :desc) do
        column :id
        column :status
        column :total do |order|
          number_to_currency(order.total)
        end
        column :created_at
      end
    end
  end

  form do |f|
    f.inputs do
      f.input :first_name
      f.input :last_name
      f.input :email
      f.input :phone
    end
    f.actions
  end
end
