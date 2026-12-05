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

    column :image do |product|
      if product.image.attached?
        image_tag(
          product.image.variant(
            resize_to_fill: [ 100, 100 ]
          )
        )
      end
    end

    column :name
    column :category
    column :price
    column :stock_quantity
    column :featured
    column :on_sale

    actions
  end

  form html: { multipart: true } do |f|
    f.inputs do
      f.input :category

      f.input :name

      f.input :description

      f.input :price,
              min: 0.01,
              input_html: { min: 0.01, step: "0.01" }

      f.input :stock_quantity,
              min: 0,
              input_html: { min: 0, step: 1 }

      f.input :featured

      f.input :on_sale

      f.input :active

      if f.object.image.attached?
        div do
          image_tag(
            f.object.image.variant(
              resize_to_limit: [ 200, 200 ]
            )
          )
        end
      end

      f.input :image,
              as: :file
    end

    f.actions
  end
end
