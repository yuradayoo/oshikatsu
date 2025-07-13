class AddGroupIdToOshis < ActiveRecord::Migration[8.0]
  def change
    add_column :oshis, :group_id, :integer
    add_index :oshis, :group_id
  end
end
