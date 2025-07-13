class RenameGenresToGroups < ActiveRecord::Migration[8.0]
  def change
	rename_table :genres, :groups
  end
end
