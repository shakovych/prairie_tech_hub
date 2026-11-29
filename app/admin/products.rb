ActiveAdmin.register Product do

  permit_params(
    :name,
    :description,
    :price,
    :stock_quantity,
    :category_id,
    :featured,
    :on_sale,
    :active,
    :image
  )

  config.filters = false

  index do
    selectable_column

    id_column

    column :name

    column :category

    column :price

    column :stock_quantity

    column :featured

    column :on_sale

    column :active

    actions
  end

  form html: {
    multipart: true
  } do |f|

    f.inputs do
      f.input :category

      f.input :name

      f.input :description

      f.input :price, input_html: { min: 0.01, step: "0.01" }

      f.input :stock_quantity

      f.input :featured

      f.input :on_sale

      f.input :active

      f.input :image,
              as: :file
    end

    f.actions
  end
end