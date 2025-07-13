class RenameGenreIdToGroupIdInOshis < ActiveRecord::Migration[8.0]
  def change
	rename_column :oshis, :genre_id, :group_id
  end
end
