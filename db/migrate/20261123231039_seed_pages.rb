class SeedPages < ActiveRecord::Migration[7.2]
  def up
    Page.create!(
      title: "About Us",
      slug: "about",
      content: "About page content"
    )

    Page.create!(
      title: "Contact Us",
      slug: "contact",
      content: "Contact page content"
    )
  end

  def down
    Page.delete_all
  end
end
