class RemoveGenderAndBirthdateFromOshis < ActiveRecord::Migration[8.0]
  def change
	remove_column :oshis, :gender, :string
    remove_column :oshis, :birthdate, :date
  end
end
