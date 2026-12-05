ActiveAdmin.register Category do
  permit_params :name,
                :description,
                :slug

  config.filters = false

  index do
    selectable_column
    id_column

    column :name
    column :description
    column :slug

    actions
  end

  form do |f|
    f.inputs do
      f.input :name
      f.input :description
      f.input :slug
    end

    f.actions
  end
end
