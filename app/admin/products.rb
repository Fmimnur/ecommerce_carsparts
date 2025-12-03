ActiveAdmin.register Product do
  permit_params :name, :description, :price, :quantity, :category_id, :on_sale, :sale_price, :image_url, :image,
                tag_ids: []

  index do
    selectable_column
    id_column
    column :image do |product|
      image_tag product.image, style: 'height: 50px;' if product.image.attached?
    end
    column :name
    column :category
    column :price
    column :quantity
    column :on_sale
    column :tags do |product|
      product.tags.pluck(:name).join(', ')
    end
    actions
  end

  filter :name
  filter :category
  filter :price
  filter :on_sale
  filter :tags

  show do
    attributes_table do
      row :id
      row :name
      row :category
      row :description
      row :price
      row :sale_price
      row :on_sale
      row :quantity
      row :tags do |product|
        product.tags.pluck(:name).join(', ')
      end
      row :image do |product|
        image_tag product.image, style: 'max-height: 200px;' if product.image.attached?
      end
      row :created_at
      row :updated_at
    end
  end

  form do |f|
    f.inputs do
      f.input :name
      f.input :description
      f.input :category
      f.input :price
      f.input :quantity
      f.input :on_sale
      f.input :sale_price
      f.input :tags, as: :check_boxes, collection: Tag.all
      f.input :image, as: :file
    end
    f.actions
  end
end
