class CreateSupportLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :support_logs do |t|
      t.text :content
      t.date :date
      t.references :user, null: false, foreign_key: true
      t.references :oshi, null: false, foreign_key: true

      t.timestamps
    end
  end
end
