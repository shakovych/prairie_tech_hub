ActiveAdmin.register Order do

  permit_params :status

  config.filters = false

  index do

    selectable_column

    id_column

    column :user

    column :status

    column :total_amount

    column :created_at

    actions
  end

  form do |f|

    f.inputs do

      f.input :status,
              as: :select,
              collection: [
                "pending",
                "paid",
                "shipped",
                "cancelled"
              ]

    end

    f.actions
  end

end