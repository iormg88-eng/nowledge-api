class MakeAgriUserOptional < ActiveRecord::Migration[8.1]
  def change
    change_column_null :agris, :user_id, true
  end
end
