ActiveAdmin.register Province do
  permit_params :name, :abbr, :gst, :pst, :hst

  index do
    selectable_column
    id_column
    column :name
    column :abbr
    column :gst
    column :pst
    column :hst
    column 'Total Tax' do |province|
      "#{province.tax_rate}%"
    end
    actions
  end

  filter :name

  form do |f|
    f.inputs do
      f.input :name
      f.input :abbr
      f.input :gst
      f.input :pst
      f.input :hst
    end
    f.actions
  end
end
