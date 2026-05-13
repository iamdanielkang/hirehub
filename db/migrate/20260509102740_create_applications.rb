class CreateApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :applications do |t|
      t.references :applicant, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.integer :status, default: 0, null: false
      t.text :notes
      t.datetime :reviewed_at
      t.string :source_slug

      t.timestamps
    end

    add_index :applications, [:applicant_id, :store_id], unique: true
  end
end
