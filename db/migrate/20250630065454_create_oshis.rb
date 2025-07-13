class CreateOshis < ActiveRecord::Migration[8.0]
  def change
    create_table :oshis do |t|
      t.string :name
      t.text :description
      t.integer :genre_id

      t.timestamps
    end
  end
end
