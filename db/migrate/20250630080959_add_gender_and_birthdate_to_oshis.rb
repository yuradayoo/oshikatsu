class AddGenderAndBirthdateToOshis < ActiveRecord::Migration[8.0]
  def change
    add_column :oshis, :gender, :string
    add_column :oshis, :birthdate, :date
  end
end
