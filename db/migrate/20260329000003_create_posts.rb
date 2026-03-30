class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.uuid :tenant_id
      t.text :curiosity, null: false   # 気になったこと（Introduction）
      t.text :trial, null: false       # やったこと（Methods）
      t.text :findings                 # わかったこと（Results）— 後から追記可
      t.string :status, null: false, default: "draft"  # draft / published

      t.timestamps
    end

    add_index :posts, :tenant_id
    add_index :posts, :status
    add_index :posts, [ :user_id, :status ]
  end
end
