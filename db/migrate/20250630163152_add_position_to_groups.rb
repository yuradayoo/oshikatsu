class AddPositionToGroups < ActiveRecord::Migration[8.0]
  def change
    add_column :groups, :position, :integer
  end
end
