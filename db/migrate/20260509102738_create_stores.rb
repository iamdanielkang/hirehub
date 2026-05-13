class CreateStores < ActiveRecord::Migration[8.1]
  def change
    create_table :stores do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :address
      t.string :suburb
      t.string :state
      t.string :postcode
      t.integer :category, default: 0, null: false
      t.integer :subscription_status, default: 0, null: false
      t.string :logo_url

      t.timestamps
    end

    add_index :stores, :slug, unique: true
    add_index :stores, "LOWER(name)", name: "index_stores_on_lower_name"
  end
end
