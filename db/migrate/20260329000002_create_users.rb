class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users, id: :uuid do |t|
      t.string :supabase_uid, null: false
      t.uuid :tenant_id
      t.string :name, null: false
      t.string :organization

      t.timestamps
    end

    add_index :users, :supabase_uid, unique: true
    add_index :users, :tenant_id
  end
end
