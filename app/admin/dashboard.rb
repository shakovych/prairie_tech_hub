
ActiveAdmin.register_page "Dashboard" do

  content do

    panel "Store Statistics" do

      ul do
        li "Products: #{Product.count}"
        li "Categories: #{Category.count}"
        li "Customers: #{User.count}"
        li "Orders: #{Order.count}"
      end

    end

  end

end