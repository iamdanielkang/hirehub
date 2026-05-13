class CreateApplicants < ActiveRecord::Migration[8.1]
  def change
    create_table :applicants do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :phone
      t.integer :availability, default: 0, null: false
      t.text :experience_summary
      t.string :claim_token, null: false

      t.timestamps
    end

    add_index :applicants, :email, unique: true
    add_index :applicants, :claim_token, unique: true
  end
end
