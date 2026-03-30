class CreateResultLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :result_logs, id: :uuid do |t|
      t.references :post, null: false, foreign_key: true, type: :uuid
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.text :body, null: false  # 追記内容

      t.timestamps
    end
  end
end
