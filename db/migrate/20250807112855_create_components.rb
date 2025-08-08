class CreateComponents < ActiveRecord::Migration[8.0]
  def change
    create_table :components do |t|
      t.string :name
      t.string :component_type
      t.boolean :global, default: false
      t.json :content, default: { "html_content": "", "css_content": "", "js_content": "" }
      t.json :editable_fields, default: {}
      t.json :field_types, default: {}
      t.json :template_patterns, default: {}

      t.timestamps
    end
  end
end
