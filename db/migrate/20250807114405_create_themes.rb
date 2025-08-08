class CreateThemes < ActiveRecord::Migration[8.0]
  def change
    create_table :themes do |t|
      t.string :name
      t.text :description
      t.string :image_url
      t.json :pages, default: { "Home": { "theme_page_id": Time.now.to_i, "slug": "home", "package_type": "Bespoke", "position": "1", "components": [] }, "About Us": { "theme_page_id": (Time.now.to_i + 1), "slug": "about-us", "package_type": "Bespoke", "position": "2", "components": [] }, "Services": { "theme_page_id": (Time.now.to_i + 2), "slug": "services", "package_type": "Bespoke", "position": "3", "components": [] }, "Contact Us": { "theme_page_id": (Time.now.to_i + 3), "slug": "contact-us", "package_type": "Bespoke", "position": "4", "components": [] } }

      t.timestamps
    end
  end
end
