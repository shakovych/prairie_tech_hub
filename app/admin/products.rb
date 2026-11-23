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

  index do
    selectable_column

    id_column

    column :name

    column :price

    column :stock_quantity

    column :category

    actions
  end

  form do |f|
    f.inputs do
      f.input :name

      f.input :description

      f.input :price

      f.input :stock_quantity

      f.input :category

      f.input :featured

      f.input :on_sale

      f.input :active

      f.input :image,
              as: :file
    end

    f.actions
  end
end