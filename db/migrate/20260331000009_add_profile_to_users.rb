class AddProfileToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :bio, :string
    add_column :users, :avatar_url, :string
    add_column :users, :prefecture, :string
    add_column :users, :x_url, :string
    add_column :users, :instagram_url, :string
    add_column :users, :note_url, :string
    add_column :users, :youtube_url, :string
    add_column :users, :tiktok_url, :string
  end
end
